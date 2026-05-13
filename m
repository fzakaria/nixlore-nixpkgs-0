From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcp: 0.24.2 -> 0.24.8
Date: Wed, 13 May 2026 17:30:52 +0000
Message-ID: <519860.patch.560f565a6406@nixpkgs.nixlore.dev>
In-Reply-To: <519860@nixpkgs.nixlore.dev>
References: <519860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519860/commits/560f565a6406d16c7b093342ddcdc53ea82b15fd
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcp/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
index 4601ddacc909..0dddb9344de1 100644
--- a/pkgs/by-name/xc/xcp/package.nix
+++ b/pkgs/by-name/xc/xcp/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xcp";
-  version = "0.24.2";
+  version = "0.24.8";
 
   src = fetchFromGitHub {
     owner = "tarka";
     repo = "xcp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ojk2khNLKhnAbWlBG2QEhcVrXz5wuC92IOEG3o58E3A=";
+    tag = "xcp-v${finalAttrs.version}";
+    hash = "sha256-OuwzgtMQMQcWhQnwD1Ow2fsT0yhl+DVGkqoebe2osf8=";
   };
 
-  cargoHash = "sha256-uJVm9nxXXfn4ZEIYoX2XMhZN7Oduwi1D8wZmv64mx60=";
+  cargoHash = "sha256-8WRiHHMvYwwx7AxuovGjnn83AxIAJK0T86b2WCOtGuw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -57,6 +57,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # thread 'test_sockets_dir::test_with_parallel_file_driver' panicked at tests/common.rs:1178:5:
     # assertion failed: to.exists()
     "--skip=test_sockets_dir::test_with_parallel_file_driver"
+
+    # failing in sandbox
+    "--skip=dir_copy_deref_symlinks::test_with_parallel_file_driver"
   ];
 
   postInstall = ''
