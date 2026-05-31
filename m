From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueprint-compiler: set strictDeps
Date: Sun, 31 May 2026 00:41:00 +0000
Message-ID: <526175.patch.f2da850dfd89@nixpkgs.nixlore.dev>
In-Reply-To: <526175@nixpkgs.nixlore.dev>
References: <526175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526175/commits/f2da850dfd89d85495a3261a58245902ca5468ae
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/bl/blueprint-compiler/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bl/blueprint-compiler/package.nix b/pkgs/by-name/bl/blueprint-compiler/package.nix
index 8482a5a965f4..f6c53be3fd4c 100644
--- a/pkgs/by-name/bl/blueprint-compiler/package.nix
+++ b/pkgs/by-name/bl/blueprint-compiler/package.nix
@@ -31,8 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
+    gobject-introspection
     meson
     ninja
+    python3
     wrapGAppsNoGuiHook
   ];
 
@@ -86,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  strictDeps = true;
+
   meta = {
     description = "Markup language for GTK user interface files";
     mainProgram = "blueprint-compiler";
