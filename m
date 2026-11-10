From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blightmud, blightmud-tts: add missing dependencies
Date: Tue, 10 Nov 2026 10:45:51 +0000
Message-ID: <586042.patch.ea32d3279bcb@nixpkgs.nixlore.dev>
In-Reply-To: <586042@nixpkgs.nixlore.dev>
References: <586042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586042/commits/ea32d3279bcbe37f79fee93c46fcd43295729225
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570943 (oniguruma)
Part of: #570939 (libgit2)
---
 pkgs/by-name/bl/blightmud/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bl/blightmud/package.nix b/pkgs/by-name/bl/blightmud/package.nix
index 1c881017d540..b8d3eaf097de 100644
--- a/pkgs/by-name/bl/blightmud/package.nix
+++ b/pkgs/by-name/bl/blightmud/package.nix
@@ -5,6 +5,8 @@
   rustPlatform,
   pkg-config,
   alsa-lib,
+  libgit2,
+  oniguruma,
   openssl,
   withTTS ? false,
   speechd-minimal,
@@ -34,6 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
+    oniguruma
     openssl
   ]
   ++ lib.optionals (withTTS && stdenv.hostPlatform.isLinux) [ speechd-minimal ]
