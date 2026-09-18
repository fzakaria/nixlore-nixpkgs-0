From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtk-doc: modernize
Date: Fri, 18 Sep 2026 12:16:40 +0000
Message-ID: <564567.patch.26c3ff7b213a@nixpkgs.nixlore.dev>
In-Reply-To: <564567@nixpkgs.nixlore.dev>
References: <564567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564567/commits/26c3ff7b213a477c483a890db8c46b841f5da690
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicit strictDeps is not needed, this is set by buildPythonApplication.
---
 pkgs/by-name/gt/gtk-doc/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-doc/package.nix b/pkgs/by-name/gt/gtk-doc/package.nix
index 67f54759ee1a..97117f61992b 100644
--- a/pkgs/by-name/gt/gtk-doc/package.nix
+++ b/pkgs/by-name/gt/gtk-doc/package.nix
@@ -33,11 +33,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace meson.build \
-      --replace "pkg-config" "$PKG_CONFIG"
+      --replace-fail "pkg-config" "$PKG_CONFIG"
   '';
 
-  strictDeps = true;
-
   depsBuildBuild = [
     python3
     pkg-config
@@ -77,7 +75,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   postFixup = ''
     # Do not propagate Python
     substituteInPlace $out/nix-support/propagated-build-inputs \
-      --replace "${python3}" ""
+      --replace-fail "${python3}" ""
   '';
 
   passthru = {
