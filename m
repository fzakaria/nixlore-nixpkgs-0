From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron: fix update script
Date: Thu, 10 Sep 2026 08:29:17 +0000
Message-ID: <561844.patch.723f7f655bd9@nixpkgs.nixlore.dev>
In-Reply-To: <561844@nixpkgs.nixlore.dev>
References: <561844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561844/commits/723f7f655bd96e076550e3ae1832e414a3e14141
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/555729 changed yarn hashes but
didn't apply the changes to the electron update script.
---
 pkgs/development/tools/electron/update.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index ad6124847afb..9f8d3cadae36 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -118,9 +118,9 @@ def get_chromium_gn_source(chromium_tag: str) -> dict:
 def get_electron_yarn_data(electron_tag: str) -> dict:
     print(f"yarn-berry-fetcher prefetch", file=sys.stderr)
     with tempfile.TemporaryDirectory() as tmp_dir:
-        print(f"Patching yarn.lock for yarn 4.14 support", file=sys.stderr)
+        print(f"Patching yarn.lock for yarn 4.18 support", file=sys.stderr)
         yarn_lock_file=get_electron_file(electron_tag, "yarn.lock")
-        patched_yarn_lock_file=yarn_lock_file.replace('version: 8', 'version: 9', count=1)
+        patched_yarn_lock_file=yarn_lock_file.replace('version: 8', 'version: 10', count=1)
         with open(tmp_dir + "/yarn.lock", "w") as f:
             f.write(patched_yarn_lock_file)
         missing_hashes_str = (
