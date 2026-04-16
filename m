From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixpkgs-plugin-update: fall back to GitHub tag feeds
Date: Thu, 16 Apr 2026 02:42:13 +0000
Message-ID: <510468.patch.9326dae295b2@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468/commits/9326dae295b2a9c51786385116c524858899cd57
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When GraphQL is unavailable, use GitHub's tag feed as a cheap ordered source
of recent tags before falling back to git ls-remote.

This preserves the recent-tag selection policy for unauthenticated and
rate-limited runs without cloning repositories or adding another expensive API
path.
---
 .../src/nixpkgs_plugin_update/__init__.py     | 71 ++++++++++++++++---
 1 file changed, 62 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index 5ad07803567d..6c5922e9a107 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -326,16 +326,51 @@ class RepoGitHub(Repo):
         with urllib.request.urlopen(req, timeout=10) as response:
             return json.load(response)
 
+    @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
+    def _get_recent_tags_from_atom(self) -> list[str]:
+        tags_url = self.url("tags.atom")
+        tags_req = make_request(tags_url, self.token)
+        with urllib.request.urlopen(tags_req, timeout=10) as response:
+            xml = response.read()
+
+        root = ET.fromstring(xml)
+        tags = []
+        for entry in root.findall(ATOM_ENTRY):
+            link = entry.find(ATOM_LINK)
+            if link is None:
+                continue
+
+            href = link.get("href")
+            if not href:
+                continue
+
+            tag_name = Path(urlparse(href).path).name
+            if tag_name:
+                tags.append(tag_name)
+
+        return tags
+
+    def _get_latest_tag_from_fallbacks(self) -> str | None:
+        try:
+            recent_tags = self._get_recent_tags_from_atom()
+            if recent_tags:
+                latest_tag = first_release_tag(recent_tags)
+                return latest_tag if latest_tag is not None else recent_tags[0]
+        except (urllib.error.URLError, ET.ParseError) as e:
+            log.warning(
+                "Failed to fetch GitHub tag feed for %s/%s: %s",
+                self.owner,
+                self.repo,
+                e,
+            )
+
+        return super().get_latest_tag()
+
     @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
     def get_latest_tag(self) -> str | None:
         try:
             if not self.token or self.token == "":
-                log.info(
-                    "No GitHub token available for %s/%s, using git ls-remote fallback",
-                    self.owner,
-                    self.repo,
-                )
-                return super().get_latest_tag()
+                return self._get_latest_tag_from_fallbacks()
 
             query = """
             query GetRecentTags($owner: String!, $name: String!) {
@@ -354,17 +389,28 @@ class RepoGitHub(Repo):
             )
 
             if "errors" in data:
+                if any(
+                    error.get("code") == "graphql_rate_limit"
+                    or error.get("type") == "RATE_LIMIT"
+                    for error in data["errors"]
+                ):
+                    log.warning(
+                        "GitHub GraphQL rate limit hit for %s/%s, falling back to tag feeds",
+                        self.owner,
+                        self.repo,
+                    )
+                    return self._get_latest_tag_from_fallbacks()
                 log.warning(
                     "GraphQL errors for %s/%s: %s",
                     self.owner,
                     self.repo,
                     data["errors"],
                 )
-                return None
+                return self._get_latest_tag_from_fallbacks()
 
             repo = data.get("data", {}).get("repository")
             if not repo:
-                return None
+                return self._get_latest_tag_from_fallbacks()
 
             recent_tags = [node["name"] for node in repo["refs"]["nodes"]]
             if not recent_tags:
@@ -373,6 +419,13 @@ class RepoGitHub(Repo):
             latest_tag = first_release_tag(recent_tags)
             return latest_tag if latest_tag is not None else recent_tags[0]
 
+        except urllib.error.HTTPError as e:
+            if e.code in (401, 403):
+                raise RuntimeError(
+                    "GitHub GraphQL auth failed for "
+                    f"{self.owner}/{self.repo} ({e.code}); refresh GITHUB_TOKEN"
+                ) from e
+            raise
         except Exception as e:
             log.warning(
                 "Error fetching version info for %s/%s: %s",
@@ -381,7 +434,7 @@ class RepoGitHub(Repo):
                 e,
                 exc_info=True,
             )
-            return None
+            return self._get_latest_tag_from_fallbacks()
 
     def _check_for_redirect(self, url: str, req: http.client.HTTPResponse):
         response_url = req.geturl()
