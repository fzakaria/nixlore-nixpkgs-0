From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: remove compilers from the runtime closure
Date: Sun, 22 Nov 2026 21:07:39 +0000
Message-ID: <591852.patch.ecfabad11abb@nixpkgs.nixlore.dev>
In-Reply-To: <591852@nixpkgs.nixlore.dev>
References: <591852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591852/commits/ecfabad11abb6b5fd2e80b68fa5a2f5af0d73807
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sets rpath = true, which puts rustc's lib directory in the
RUNPATH of librustdesk.so even though nothing loads from it. The
library is also left unstripped, because buildDartApplication turns
stripping off, so its debug info keeps gcc and glibc-dev around.

The closure goes from 2.9 GiB to 1.0 GiB.

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 0a4a8e9087fe167045d0182dc2fed16faa9c046b)
---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 511e84e400f8..8b67a8e3ff24 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -79,6 +79,12 @@ flutter329.buildFlutterApplication rec {
   strictDeps = true;
   env.VCPKG_ROOT = "/homeless-shelter"; # idk man, makes the build go since https://github.com/21pages/hwcodec/commit/1873c34e3da070a462540f61c0b782b7ab15dc84
   env.OPENSSL_NO_VENDOR = true;
+  # upstream sets rpath = true, which keeps all of rustc in the closure
+  env.CARGO_PROFILE_RELEASE_RPATH = "false";
+
+  # buildDartApplication turns stripping off, and libapp.so has to stay as it is
+  dontStrip = false;
+  stripAllList = [ "app/rustdesk/lib/librustdesk.so" ];
 
   # Configure the Flutter/Dart build
   sourceRoot = "${src.name}/flutter";
