From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: remove compilers from the runtime closure
Date: Wed, 04 Nov 2026 20:24:34 +0000
Message-ID: <583312.patch.0a4a8e9087fe@nixpkgs.nixlore.dev>
In-Reply-To: <583312@nixpkgs.nixlore.dev>
References: <583312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583312/commits/0a4a8e9087fe167045d0182dc2fed16faa9c046b
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sets rpath = true, which puts rustc's lib directory in the
RUNPATH of librustdesk.so even though nothing loads from it. The
library is also left unstripped, because buildDartApplication turns
stripping off, so its debug info keeps gcc and glibc-dev around.

The closure goes from 2.9 GiB to 1.0 GiB.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 1a4c8be11028..e27c3f38292a 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -82,6 +82,12 @@ flutter329.buildFlutterApplication rec {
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
