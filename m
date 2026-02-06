From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gitlab: update update script to use SRI hashes
Date: Fri, 06 Feb 2026 16:02:26 +0000
Message-ID: <487670.patch.9a91ec8f930c@nixpkgs.nixlore.dev>
In-Reply-To: <487670@nixpkgs.nixlore.dev>
References: <487670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487670/commits/9a91ec8f930c9f514be4345c1e54521bfa17c4c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90a9a62d080fb98463984bf78b733e6f8d809c11)
---
 pkgs/by-name/gi/gitlab/data.json   |  6 +++---
 pkgs/by-name/gi/gitlab/package.nix |  6 +++---
 pkgs/by-name/gi/gitlab/update.py   | 16 +++++++++++++---
 3 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab/data.json b/pkgs/by-name/gi/gitlab/data.json
index f958dc4c46c0..6865203c3037 100644
--- a/pkgs/by-name/gi/gitlab/data.json
+++ b/pkgs/by-name/gi/gitlab/data.json
@@ -1,8 +1,8 @@
 {
   "version": "18.7.2",
-  "repo_hash": "0jzmy892x0ghp9pdlan27w25s83zgk1dm4fzahsdll022zbfnmgl",
-  "yarn_hash": "1b4ahi47n0wy2jzlyqx71f4xndp1mbvmzcb1mx5ss40dfgiq560q",
-  "frontend_islands_yarn_hash": "1h9nggif6979s2vpsk0vx6ds1j33dgyd10gv0ya6avm68nljvni5",
+  "repo_hash": "sha256-9FXr1hcCUNo0VN+R2sJ8fyBdBD/CKtpuuvCBLhLy9Us=",
+  "yarn_hash": "sha256-GJiC43MNEK1Lr2GxX/eq4TbbiQunY0+/FJ4De0iEiqw=",
+  "frontend_islands_yarn_hash": "sha256-JdotqUWmbmWUB/uB0PxrY8igm+kbTH230Okk4+J7NsE=",
   "owner": "gitlab-org",
   "repo": "gitlab",
   "rev": "v18.7.2-ee",
diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index 35c1a46a2805..50447b879cb4 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -47,7 +47,7 @@ let
     owner = data.owner;
     repo = data.repo;
     rev = data.rev;
-    sha256 = data.repo_hash;
+    hash = data.repo_hash;
   };
 
   rubyEnv = bundlerEnv rec {
@@ -191,11 +191,11 @@ let
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = src + "/yarn.lock";
-      sha256 = data.yarn_hash;
+      hash = data.yarn_hash;
     };
     frontendIslandsYarnOfflineCache = fetchYarnDeps {
       yarnLock = src + "/ee/frontend_islands/yarn.lock";
-      sha256 = data.frontend_islands_yarn_hash;
+      hash = data.frontend_islands_yarn_hash;
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/gi/gitlab/update.py b/pkgs/by-name/gi/gitlab/update.py
index cb0de7ed1bec..b5771a73b6c0 100755
--- a/pkgs/by-name/gi/gitlab/update.py
+++ b/pkgs/by-name/gi/gitlab/update.py
@@ -49,28 +49,38 @@ class GitLabRepo:
             reverse=True,
         )
         return versions
+
     def get_git_hash(self, rev: str):
-        return (
+        prefetch_output = (
             subprocess.check_output(
                 [
-                    "nix-prefetch-url",
+                    "nix",
+                    "store",
+                    "prefetch-file",
                     "--unpack",
+                    "--json",
                     f"https://gitlab.com/{self.owner}/{self.repo}/-/archive/{rev}/{self.repo}-{rev}.tar.gz",
                 ]
             )
             .decode("utf-8")
             .strip()
         )
+        return json.loads(prefetch_output)["hash"]
 
     def get_yarn_hash(self, rev: str, yarn_lock_path="yarn.lock"):
         with tempfile.TemporaryDirectory() as tmp_dir:
             with open(tmp_dir + "/yarn.lock", "w") as f:
                 f.write(self.get_file(yarn_lock_path, rev))
-            return (
+            hash = (
                 subprocess.check_output(["prefetch-yarn-deps", tmp_dir + "/yarn.lock"])
                 .decode("utf-8")
                 .strip()
             )
+            return (
+                subprocess.check_output(["nix-hash", "--type", "sha256", "--to-sri", hash])
+                .decode("utf-8")
+                .strip()
+            )
 
     @staticmethod
     def rev2version(tag: str) -> str:
