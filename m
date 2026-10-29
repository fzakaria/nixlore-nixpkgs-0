From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agentaps: 0.6.0 -> 0.7.0
Date: Thu, 29 Oct 2026 11:45:21 +0000
Message-ID: <580481.patch.a02a592743b3@nixpkgs.nixlore.dev>
In-Reply-To: <580481@nixpkgs.nixlore.dev>
References: <580481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580481/commits/a02a592743b3dd7e45b426731262f379b1dc703b
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cachix/agentaps/blob/v0.7.0/CHANGELOG.md

Remove the Ghostty-specific Zig dependencies, cache setup, libc++, and
libxml2 now that upstream uses Rio's Rust terminal core and GPUI rendering.
Provide D-Bus and its session configuration for the notification test.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ag/agentaps/package.nix | 40 +++++++++-------------------
 1 file changed, 12 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ag/agentaps/package.nix b/pkgs/by-name/ag/agentaps/package.nix
index 860ef3ab7267..696bcb884a1a 100644
--- a/pkgs/by-name/ag/agentaps/package.nix
+++ b/pkgs/by-name/ag/agentaps/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  dbus,
   git,
   pkg-config,
   makeWrapper,
@@ -14,17 +15,14 @@
   libGL,
   libxcb,
   libxkbcommon,
-  libxml2,
-  llvmPackages,
   qt6,
   vulkan-loader,
   wayland,
-  zig_0_16,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agentaps";
-  version = "0.6.0";
+  version = "0.7.0";
 
   __structuredAttrs = true;
 
@@ -32,24 +30,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cachix";
     repo = "agentaps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JBAIr21yk81+pSQnnNXv4hdZEUY9HngYGJP+5/Wqa2I=";
+    hash = "sha256-5221voW4impMuIoOaNi7xhFU0tb3JlnxwP5E99ZX0O4=";
   };
 
-  cargoHash = "sha256-K3c1FZWUE5bX56OcdO452qrQ4St0HXWZiWFBKWoyjX4=";
+  cargoHash = "sha256-E0jX6wQDqwPm25pOXza2L3JJ75PkjXDzgeSFNEInjHg=";
 
-  zigDeps = zig_0_16.fetchDeps {
-    inherit (finalAttrs) pname version;
-    src = "${finalAttrs.cargoDeps}/source-registry-0/gpui-libghostty-0.3.1/vendor/ghostty";
-    fetchAll = true;
-    hash = "sha256-l6BjpfE7S/q4D0BIx5p6EfdawgovZ2PtOUWH3eWEuc8=";
-  };
+  postPatch = ''
+    substituteInPlace src/system_notifications/tests.rs \
+      --replace-fail '"--session"' '"--config-file=${dbus}/share/dbus-1/session.conf"'
+  '';
 
   nativeBuildInputs = [
     makeWrapper
     pkg-config
     qt6.wrapQtAppsHook
     wrapGAppsHook4
-    zig_0_16
   ];
 
   buildInputs = [
@@ -60,26 +55,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libGL
     libxcb
     libxkbcommon
-    libxml2
-    llvmPackages.libcxx
     qt6.qtbase
     vulkan-loader
     wayland
   ];
 
-  # Cargo drives the embedded Ghostty build.
-  dontUseZigBuild = true;
-  dontUseZigCheck = true;
-  dontUseZigInstall = true;
-
-  postConfigure = ''
-    export GHOSTTY_ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
-    cp -r ${finalAttrs.zigDeps} "$GHOSTTY_ZIG_GLOBAL_CACHE_DIR/p"
-    chmod -R u+w "$GHOSTTY_ZIG_GLOBAL_CACHE_DIR/p"
-    mkdir -p "$GHOSTTY_ZIG_GLOBAL_CACHE_DIR/tmp"
-  '';
-
-  nativeCheckInputs = [ git ];
+  nativeCheckInputs = [
+    dbus
+    git
+  ];
 
   # The login shell test requires /bin/sh and /usr/bin/env, which are absent in the sandbox.
   checkFlags = [ "--skip=shell_env::tests::reads_path_from_a_login_shell" ];
