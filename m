From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueprint-compiler: set strictDeps
Date: Sat, 25 Jul 2026 21:39:10 +0000
Message-ID: <545768.patch.70252347da98@nixpkgs.nixlore.dev>
In-Reply-To: <545768@nixpkgs.nixlore.dev>
References: <545768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545768/commits/70252347da9884ca491335357e85f6389d9948cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
(cherry picked from commit f2da850dfd89d85495a3261a58245902ca5468ae)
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
