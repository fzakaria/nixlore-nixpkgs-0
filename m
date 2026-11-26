From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renode-bin: 1.17.0 -> 1.17.1
Date: Thu, 26 Nov 2026 11:20:59 +0000
Message-ID: <593577.patch.f1f39d5659cd@nixpkgs.nixlore.dev>
In-Reply-To: <593577@nixpkgs.nixlore.dev>
References: <593577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593577/commits/f1f39d5659cda643b50bb62caf9f836f68949560
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/renode/renode/releases/tag/v1.17.1

The release targets net10.0, so use the .NET 10 runtime. .NET 8 is
end of life.

Add docutils, which upstream now lists in tests/requirements.txt for
.robot.rst support.

Ref: https://github.com/NixOS/nixpkgs/issues/593430

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/renode-bin/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
index b64d53eb56f5..e0bfe96bcaf9 100644
--- a/pkgs/by-name/re/renode-bin/package.nix
+++ b/pkgs/by-name/re/renode-bin/package.nix
@@ -30,6 +30,7 @@ let
     with python3Packages;
     makePythonPath [
       construct
+      docutils
       psutil
       pyyaml
       requests
@@ -66,11 +67,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renode";
-  version = "1.17.0";
+  version = "1.17.1";
 
   src = fetchurl {
     url = "https://github.com/renode/renode/releases/download/v${finalAttrs.version}/renode-${finalAttrs.version}.linux.tar.gz";
-    hash = "sha256-1kz/3kjnIGS6nof/NOGGy3qo2PKW3sm7vNaot2rn/XY=";
+    hash = "sha256-1H2y296o8cR81qK2z+CMGZOdVCn62aeTnocoA4eGe74=";
   };
 
   nativeBuildInputs = [
@@ -118,13 +119,13 @@ stdenv.mkDerivation (finalAttrs: {
     mv .renode-root $out/libexec/renode
 
     makeWrapper "$out/libexec/renode/renode" "$out/bin/renode" \
-      --prefix PATH : "$out/libexec/renode:${lib.makeBinPath [ dotnetCorePackages.runtime_8_0 ]}" \
+      --prefix PATH : "$out/libexec/renode:${lib.makeBinPath [ dotnetCorePackages.runtime_10_0 ]}" \
       --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
       --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
       --prefix PYTHONPATH : "${pythonLibs}" \
       --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive"
     makeWrapper "$out/libexec/renode/renode-test" "$out/bin/renode-test" \
-      --prefix PATH : "$out/libexec/renode:${lib.makeBinPath [ dotnetCorePackages.runtime_8_0 ]}" \
+      --prefix PATH : "$out/libexec/renode:${lib.makeBinPath [ dotnetCorePackages.runtime_10_0 ]}" \
       --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules" \
       --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gtk3-x11 ]}" \
       --prefix PYTHONPATH : "${pythonLibs}" \
