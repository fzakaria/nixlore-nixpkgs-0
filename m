From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dulwich: configure update script
Date: Fri, 27 Mar 2026 00:02:37 +0000
Message-ID: <503895.patch.6918c361bffa@nixpkgs.nixlore.dev>
In-Reply-To: <503895@nixpkgs.nixlore.dev>
References: <503895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503895/commits/6918c361bffa7a7b538bbf55615f130fa326ecde
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dulwich/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
index 4d4690cf8fac..b618ab9ea3bc 100644
--- a/pkgs/development/python-modules/dulwich/default.nix
+++ b/pkgs/development/python-modules/dulwich/default.nix
@@ -11,6 +11,7 @@
   gnupg,
   gpgme,
   merge3,
+  nix-update-script,
   openssh,
   paramiko,
   pytestCheckHook,
@@ -98,6 +99,13 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "dulwich" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^dulwich-([1-9][0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Implementation of the Git file formats and protocols";
     longDescription = ''
