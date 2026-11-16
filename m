From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] t3code: align the macOS bundle with upstream
Date: Mon, 16 Nov 2026 19:10:40 +0000
Message-ID: <589125.patch.d5dbc9d88071@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125/commits/d5dbc9d8807103bc1d83c841aeb565c49675d7d6
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6-Astra)
Assisted-by: Codex (GPT-6.2-Astra)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index d0895e0999a9..b6a5355ff9b6 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -18,6 +18,7 @@
   pkg-config,
   python3,
   stdenv,
+  swift,
   vulkan-loader,
   writeDarwinBundle,
   xcbuild,
@@ -84,6 +85,7 @@ stdenv.mkDerivation (
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       cctools.libtool
       libicns
+      swift
       writeDarwinBundle
       xcbuild
     ];
@@ -206,6 +208,15 @@ stdenv.mkDerivation (
         --inherit-argv0
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Shared Electron looks for the Apple Speech helper in the source tree layout.
+      helper=native/apple-speech/build/${nodeArch}/t3-apple-speech
+      install -Dm755 "$helper" "$out/libexec/t3code/$helper"
+
+      # Match upstream's single-architecture bundle exclusions, including objc-js.
+      find "$out/libexec/t3code" -type d \
+        -path '*/prebuilds/darwin-${if stdenv.hostPlatform.isAarch64 then "x64" else "arm64"}' \
+        -prune -exec rm -rf {} +
+
       # node-pty tries to chmod this helper at runtime, but the Nix store is
       # immutable by then.
       find "$out"/libexec/t3code \
@@ -221,6 +232,24 @@ stdenv.mkDerivation (
       # stdenv.shell to avoid Darwin's intermittent ENOEXEC fallback issues.
       ${stdenv.shell} ${lib.getExe writeDarwinBundle} \
         "$out" "${appName}" t3code-desktop t3code
+
+      # Import upstream's usage descriptions without running its packaging CLI.
+      pnpm --dir scripts exec node --input-type=module - \
+        "$out/Applications/${appName}.app/Contents/Info.plist" <<'EOF'
+      import { readFileSync, writeFileSync } from "node:fs";
+      import { Effect, Path } from "effect";
+      import plist from "plist";
+      import { createBuildConfig } from "./build-desktop-artifact.ts";
+
+      const config = createBuildConfig("mac", "dir", "${finalAttrs.version}", false, false);
+      const { mac } = await Effect.runPromise(Effect.provide(config, Path.layer));
+      const file = process.argv[2];
+      const info = plist.parse(readFileSync(file, "utf8"));
+      for (const [key, value] of Object.entries(mac.extendInfo)) {
+        if (/^NS.*UsageDescription$/.test(key)) info[key] = value;
+      }
+      writeFileSync(file, plist.build(info));
+      EOF
     ''
     + ''
       install -Dm444 ${desktopIcon} \
