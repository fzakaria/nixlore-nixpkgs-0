From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: fix build for wasm targets
Date: Sun, 25 Oct 2026 15:53:28 +0000
Message-ID: <578862.patch.0dece1f8c319@nixpkgs.nixlore.dev>
In-Reply-To: <578862@nixpkgs.nixlore.dev>
References: <578862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578862/commits/0dece1f8c3191a5d1c689fc196bb8600819e64d0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/development/libraries/zlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 4060a4381fef..f6ce1007de8f 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -119,6 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
           stdenv.cc.bintools.isLLVM
           && lib.versionAtLeast stdenv.cc.bintools.version "17"
           && !stdenv.hostPlatform.isMinGW
+          # wasm-ld does not accept `--undefined-version`, and wasm has no shared libraries.
+          && !stdenv.hostPlatform.isWasm
         )
         {
           # https://reviews.llvm.org/D135402
