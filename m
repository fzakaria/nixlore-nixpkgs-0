From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixpkgs-plugin-update: generate sri hashes
Date: Tue, 16 Dec 2025 03:40:24 +0000
Message-ID: <471237.patch.2f505a77457b@nixpkgs.nixlore.dev>
In-Reply-To: <471237@nixpkgs.nixlore.dev>
References: <471237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471237/commits/2f505a77457b5a92458007762e789b9199b27ddd
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow modern conventions of generating a hash attribute with an SRI
hash.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../src/nixpkgs_plugin_update/__init__.py     | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
index ca34f52e6b8b..22373aa4207b 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
@@ -201,7 +201,7 @@ class Repo:
         return f"""fetchgit {{
       url = "{self.uri}";
       rev = "{plugin.commit}";
-      sha256 = "{plugin.sha256}";
+      hash = "{plugin.to_sri_hash()}";
     }}"""
 
 
@@ -428,7 +428,7 @@ class RepoGitHub(Repo):
       owner = "{self.owner}";
       repo = "{self.repo}";
       rev = "{plugin.commit}";
-      sha256 = "{plugin.sha256}";{submodule_attr}
+      hash = "{plugin.to_sri_hash()}";{submodule_attr}
     }}"""
 
 
@@ -483,6 +483,23 @@ class Plugin:
     def normalized_name(self) -> str:
         return self.name.replace(".", "-")
 
+    def to_sri_hash(self) -> str:
+        if self.sha256.startswith("sha256-"):
+            return self.sha256
+
+        cmd = [
+            "nix",
+            "hash",
+            "convert",
+            "--hash-algo",
+            "sha256",
+            "--to",
+            "sri",
+            self.sha256,
+        ]
+        result = subprocess.check_output(cmd, stderr=subprocess.DEVNULL)
+        return result.decode("utf-8").strip()
+
     @property
     def version(self) -> str:
         assert self.date is not None
