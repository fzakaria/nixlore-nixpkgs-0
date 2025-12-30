From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] tpnote: 1.25.16 -> 1.25.17
Date: Tue, 30 Dec 2025 00:32:02 +0000
Message-ID: <475186.patch.939716e0f0d8@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/939716e0f0d869a7dcbbd4bc13722fe45730db95
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getreu/tp-note/releases/tag/v1.25.17

Closes #470485
---
 pkgs/by-name/tp/tpnote/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
index 06f44f3036fc..c49129093465 100644
--- a/pkgs/by-name/tp/tpnote/package.nix
+++ b/pkgs/by-name/tp/tpnote/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tpnote";
-  version = "1.25.16";
+  version = "1.25.17";
 
   src = fetchFromGitHub {
     owner = "getreu";
     repo = "tp-note";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gltzK1C+4qddJ49vv+OZ8AVuMeBWArwOZkL+v7cxFzw=";
+    hash = "sha256-XOoqPhWS50kj2n48A0SyOuUZHsoP7YxMrWpzgpTr/DY=";
   };
 
-  cargoHash = "sha256-OH3aSQdcAGNRJWGmgQ4LNnD89hqCIEh+ieHosjFhAbk=";
+  cargoHash = "sha256-4e06W8Q+pJTcUgfDSHU1ZTMG/55mYvJ6DAX3QeAa9TI=";
 
   nativeBuildInputs = [
     cmake
@@ -34,6 +34,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     oniguruma
   ];
 
+  postPatch = ''
+    # In these `Cargo.toml`s, local dependencies should be specified by path,
+    # otherwise they will be looked up in vendored dependencies.
+    substituteInPlace tpnote/Cargo.toml \
+      --replace-fail 'tpnote-lib = { version =' 'tpnote-lib = { path = "../tpnote-lib", version ='
+
+    substituteInPlace tpnote-lib/Cargo.toml \
+      --replace-fail 'tpnote-html2md = { version =' 'tpnote-html2md = { path = "../tpnote-html2md", version ='
+  '';
+
   postInstall = ''
     installManPage docs/build/man/man1/tpnote.1
   '';
