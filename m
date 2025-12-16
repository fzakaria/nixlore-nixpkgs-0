From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-plugin-update: no token fallback
Date: Tue, 16 Dec 2025 16:07:33 +0000
Message-ID: <471396.patch.21d418865b6f@nixpkgs.nixlore.dev>
In-Reply-To: <471396@nixpkgs.nixlore.dev>
References: <471396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471396/commits/21d418865b6f092645962010e74d4c65ef75fdbb
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GraphQL endpoint introduced in previous tagging work requires a
GITHUB_TOKEN. Fallback to `git ls-remote` when we don't have a token to
work with.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../src/nixpkgs_plugin_update/__init__.py                 | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index 22373aa4207b..1ddf7f58f17b 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -288,6 +288,14 @@ class RepoGitHub(Repo):
     @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
     def get_latest_tag(self) -> str | None:
         try:
+            if not self.token or self.token == "":
+                log.info(
+                    "No GitHub token available for %s/%s, using git ls-remote fallback",
+                    self.owner,
+                    self.repo,
+                )
+                return super().get_latest_tag()
+
             # FIXME: This fetches all tags. We need to find a way to check if a tag exists in
             # an ancestor of the default branch.
             query = """
