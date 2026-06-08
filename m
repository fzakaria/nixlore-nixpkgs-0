From: "BeLeap" <beleap@beleap.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kmp-lsp: fix lint failures
Date: Mon, 08 Jun 2026 05:48:08 +0000
Message-ID: <529396.patch.b6e451d6a767@nixpkgs.nixlore.dev>
In-Reply-To: <529396@nixpkgs.nixlore.dev>
References: <529396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529396/commits/b6e451d6a767464c9437bdd4f39c3f8539757b08
X-GitHub-Login: BeLeap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmp-lsp/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/km/kmp-lsp/package.nix b/pkgs/by-name/km/kmp-lsp/package.nix
index 937145b46b04..e5835c104cff 100644
--- a/pkgs/by-name/km/kmp-lsp/package.nix
+++ b/pkgs/by-name/km/kmp-lsp/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage rec {
   pname = "kmp-lsp";
   version = "0.20.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Hessesian";
     repo = "kmp-lsp";
@@ -29,10 +31,12 @@ rustPlatform.buildRustPackage rec {
 
   postFixup = ''
     wrapProgram $out/bin/kmp-lsp \
-      --prefix PATH : ${lib.makeBinPath [
-        fd
-        ripgrep
-      ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          fd
+          ripgrep
+        ]
+      }
   '';
 
   meta = {
