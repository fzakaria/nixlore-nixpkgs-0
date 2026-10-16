From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rssguard: 4.8.6 -> 5.2.5
Date: Fri, 16 Oct 2026 02:52:06 +0000
Message-ID: <574680.patch.fa774071d3cd@nixpkgs.nixlore.dev>
In-Reply-To: <574680@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680/commits/fa774071d3cd8f29b807432e852fa303bca94175
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/martinrotter/rssguard/releases/tag/5.2.5

5.x builds a Go helper (rssguard-article-extractor) via CMake, so add go
with vendored modules, and fetch submodules, which are now compiled into
librssguard.

Also replace mpvqt with mpv-unwrapped, as only libmpv is used, and
enable the libmpv media player explicitly.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/rs/rssguard/package.nix | 31 ++++++++++++++++++++++++----
 2 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 428205306995..f6da4cf43fe1 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -195,6 +195,8 @@
 
 - `tcl.mkTclDerivation` now enables `strictDeps` and `__structuredAttrs`.
 
+- `rssguard` 5.x uses a new database layer. Regenerate your database after upgrading, following the [RSS Guard migration notes](https://rssguard.readthedocs.io/en/stable/contrib/migrate.html).
+
 - `pdns` has been updated from `5.0.x` to `5.1.x`. Please be sure to review the [Upgrade Notes](https://doc.powerdns.com/authoritative/upgrading.html#to-5-1-0) before upgrading. Namely LUA record updates are no longer allowed by default, and the embedded webserver no longer includes a `access-control-allow-origin: *` header by default.
 
 - LibreOffice upstream switched from Fresh/Still stable branches to a single Stable branch; `libreoffice` and `libreoffice-qt` work as before, but more specific aliases like `libreoffice-fresh` should be replaced.
diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 05d08dd9b9a8..53ce934e1e65 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -3,46 +3,69 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  buildGoModule,
+  go,
   qt6,
-  kdePackages,
+  mpv-unwrapped,
   wrapGAppsHook4,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rssguard";
-  version = "4.8.6";
+  version = "5.2.5";
 
   src = fetchFromGitHub {
     owner = "martinrotter";
     repo = "rssguard";
     tag = finalAttrs.version;
-    sha256 = "sha256-2gwzk23t9WRHrXlASzba9HQRijHjH0nfWsBjMcqgq68=";
+    sha256 = "sha256-Q1TRIBvFWrc2+TdlmsRCWkMM916VGbkXIWnQ6QREn/o=";
+    fetchSubmodules = true;
   };
 
+  # Go modules for rssguard-article-extractor, which is built by CMake
+  postPatch = ''
+    cp -r ${finalAttrs.passthru.goModules} resources/scripts/standalone/article-extractor/vendor
+  '';
+
   buildInputs = [
     qt6.qtbase
     qt6.qtmultimedia
     qt6.qtwebengine
     qt6.qttools
     qt6.qt5compat
-    kdePackages.mpvqt
+    mpv-unwrapped
   ];
   nativeBuildInputs = [
     cmake
+    go
     wrapGAppsHook4
     qt6.wrapQtAppsHook
+    writableTmpDirAsHomeHook
   ];
 
   # This string must have quotes around Release or the package will break!
   # See https://github.com/NixOS/nixpkgs/issues/563621
   cmakeBuildType = "\"Release\"";
 
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux) ];
+
+  env.GOFLAGS = "-mod=vendor -trimpath";
+
   dontWrapGApps = true;
 
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru.goModules =
+    (buildGoModule {
+      pname = "rssguard-article-extractor";
+      inherit (finalAttrs) version src;
+      modRoot = "resources/scripts/standalone/article-extractor";
+      vendorHash = "sha256-SUwNdHh9XAgX/2Jm0LK8kNjNZNu/1kRuk7/ew2WI3rg=";
+    }).goModules;
+
   meta = {
     description = "Simple RSS/Atom feed reader with online synchronization";
     mainProgram = "rssguard";
