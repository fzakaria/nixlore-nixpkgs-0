From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdbook-cmdrun: use nodejs, not nodePackages.nodejs
Date: Sun, 14 Dec 2025 22:34:20 +0000
Message-ID: <470862.patch.8cc1e7887be7@nixpkgs.nixlore.dev>
In-Reply-To: <470862@nixpkgs.nixlore.dev>
References: <470862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470862/commits/8cc1e7887be75f69defe342869f4f28e9e32493a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-cmdrun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-cmdrun/package.nix b/pkgs/by-name/md/mdbook-cmdrun/package.nix
index a82528518412..125056be57e0 100644
--- a/pkgs/by-name/md/mdbook-cmdrun/package.nix
+++ b/pkgs/by-name/md/mdbook-cmdrun/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   mdbook,
-  nodePackages,
+  nodejs,
   python3,
   util-linux,
   rustPlatform,
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage {
 
   nativeCheckInputs = [
     mdbook # used by tests/book.rs
-    nodePackages.nodejs # used by tests/regression/inline_call/input.md
+    nodejs # used by tests/regression/inline_call/input.md
     python3 # used by tests/regression/py_*
     util-linux # used by tests/regression/shell/input.md
   ];
