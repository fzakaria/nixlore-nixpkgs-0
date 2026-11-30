From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nihstro: fix darwin build
Date: Mon, 30 Nov 2026 21:33:57 +0000
Message-ID: <595808.patch.30308939b5b0@nixpkgs.nixlore.dev>
In-Reply-To: <595808@nixpkgs.nixlore.dev>
References: <595808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595808/commits/30308939b5b0de73bff31a6fbf7cb0b7b57ad860
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ni/nihstro/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nihstro/package.nix b/pkgs/by-name/ni/nihstro/package.nix
index 730e59cde991..19a789074abb 100644
--- a/pkgs/by-name/ni/nihstro/package.nix
+++ b/pkgs/by-name/ni/nihstro/package.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ boost ];
 
+  # shader_bytecode.h specializes std::make_unsigned, which clang rejects by default.
+  # azahar builds nihstro's headers with the same flag.
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-invalid-specialization";
+
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   passthru = {
@@ -43,7 +47,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "nihstro-assemble";
     platforms = lib.platforms.unix ++ lib.platforms.windows;
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
