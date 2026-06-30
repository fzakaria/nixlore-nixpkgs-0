From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shared-mime-info: 2.4 -> 2.5.1
Date: Tue, 30 Jun 2026 12:14:24 +0000
Message-ID: <537027.patch.7315bec4324e@nixpkgs.nixlore.dev>
In-Reply-To: <537027@nixpkgs.nixlore.dev>
References: <537027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537027/commits/7315bec4324e6e2ce9263c1e0f39d0fe1371ebd7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.freedesktop.org/xdg/shared-mime-info/-/blob/2.5.1/NEWS

diff: https://gitlab.freedesktop.org/xdg/shared-mime-info/-/compare/2.4...2.5.1
---
 pkgs/by-name/sh/shared-mime-info/package.nix | 27 +++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shared-mime-info/package.nix b/pkgs/by-name/sh/shared-mime-info/package.nix
index 51521a613d37..a09f6f40c8d2 100644
--- a/pkgs/by-name/sh/shared-mime-info/package.nix
+++ b/pkgs/by-name/sh/shared-mime-info/package.nix
@@ -10,10 +10,20 @@
   glib,
   shared-mime-info,
 }:
-
+let
+  # Upstream doesn't pin the version of `xdgmime` in their git repository,
+  # so it has to be fetched separately.
+  xdgmime = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "xdg";
+    repo = "xdgmime";
+    rev = "04ce4cd90cb3fa77d5348662de221a6f33b21b17";
+    hash = "sha256-0sjH6qG0RYb1kCw4+veTpzv1zJCzoTd2LPa9pqsZrgY=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shared-mime-info";
-  version = "2.4";
+  version = "2.5.1";
 
   outputs = [
     "out"
@@ -24,10 +34,18 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "xdg";
     repo = "shared-mime-info";
-    rev = finalAttrs.version;
-    hash = "sha256-5eyMkfSBUOD7p8woIYTgz5C/L8uQMXyr0fhL0l23VMA=";
+    tag = finalAttrs.version;
+    hash = "sha256-FZFrsCYRyLSFWSOlAt+f6jUEVNy52plhEytu+0tFFvU=";
   };
 
+  # Disable fuzzing support for xdgmime: shared-mime-info doesn't use it,
+  # and it requires Linux-only APIs
+  postPatch = ''
+    cp -r --no-preserve=mode ${xdgmime} subprojects/xdgmime
+    substituteInPlace subprojects/xdgmime/meson.build \
+      --replace-fail "subdir('fuzzing')" ""
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -46,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [
     "-Dupdate-mimedb=true"
+    "-Dbuild-spec=false"
   ];
 
   meta = {
