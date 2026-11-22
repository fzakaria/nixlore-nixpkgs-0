From: "Niko Cantero" <97130632+nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: enable Rust SIMD by default
Date: Sun, 22 Nov 2026 01:49:53 +0000
Message-ID: <591555.patch.3275e83a1013@nixpkgs.nixlore.dev>
In-Reply-To: <591555@nixpkgs.nixlore.dev>
References: <591555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591555/commits/3275e83a101325ecd9fea18a4f17a57cc0889431
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds ``enableRustSimd`` and enables it by default to match Mozilla's official build configuration and other distros build configurations.
---
 pkgs/build-support/build-mozilla-mach/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 9e819fa7a58e..10b58e26ab4d 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -141,6 +141,7 @@ in
   enableAddonSideload ? false,
 
   ## Optimizations
+  enableRustSimd ? true,
   enableElfhack ?
     isElfhackPlatform stdenv && !(stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isAarch64),
   enableLTO ? (
@@ -515,6 +516,7 @@ buildStdenv.mkDerivation {
     (enableFeature enableCrashReporter "crashreporter")
     (enableFeature enableNeckoWiFi "necko-wifi")
     (enableFeature enableWebRTC "webrtc")
+    (enableFeature enableRustSimd "rust-simd")
 
     (enableFeature enableDebug "debug")
     (if enableDebug then "--enable-profiling" else "--enable-optimize")
