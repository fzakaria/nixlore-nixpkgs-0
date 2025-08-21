From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-python-libraries: support GitHub repositories with tag releases only
Date: Thu, 21 Aug 2025 22:46:16 +0000
Message-ID: <435695.patch.3b64826e42b8@nixpkgs.nixlore.dev>
In-Reply-To: <435695@nixpkgs.nixlore.dev>
References: <435695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435695/commits/3b64826e42b843d33baf3f20456f0a8c10052081
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Certain repositories such as https://github.com/django/asgiref do not
contain any stable releases in the GitHub parlance but tags.

Those tags are still releases.

These repositories are important.

Let's expand the capabilities of update-python-libraries to make the
life of the hero making Python packages up-to-date.

Change-Id: Ifc7a3ecca42fc6b449f3f2dffc7b4e7651c0f0ba
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 .../update-python-libraries/update-python-libraries.py | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/update-python-libraries/update-python-libraries.py b/pkgs/by-name/up/update-python-libraries/update-python-libraries.py
index 0c8f81c763f6..b8e1b81b437a 100755
--- a/pkgs/by-name/up/update-python-libraries/update-python-libraries.py
+++ b/pkgs/by-name/up/update-python-libraries/update-python-libraries.py
@@ -283,7 +283,14 @@ def _get_latest_version_github(attr_path, package, extension, current_version, t
     releases = list(filter(lambda x: not x["prerelease"], all_releases))
 
     if len(releases) == 0:
-        raise ValueError(f"{homepage} does not contain any stable releases")
+        logging.warning(f"{homepage} does not contain any stable releases, looking for tags instead...")
+        url = f"https://api.github.com/repos/{owner}/{repo}/tags"
+        all_tags = _fetch_github(url)
+        # Releases are used with a couple of fields that tags possess as well. We will fake these releases.
+        releases = [{'tag_name': tag['name'], 'tarball_url': tag['tarball_url']} for tag in all_tags]
+
+    if len(releases) == 0:
+        raise ValueError(f"{homepage} does not contain any stable releases neither tags, stopping now.")
 
     versions = map(lambda x: strip_prefix(x["tag_name"]), releases)
     version = _determine_latest_version(current_version, target, versions)
@@ -457,6 +464,7 @@ def _update_package(path, target):
             successful_fetch = True
             break
         except ValueError:
+            logging.exception(f"Failed to fetch releases for {pname}")
             continue
 
     if not successful_fetch:
