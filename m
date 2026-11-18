From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warzone2100: fix build with abseil 20260817
Date: Wed, 18 Nov 2026 15:57:17 +0000
Message-ID: <589973.patch.45c59bc52bf2@nixpkgs.nixlore.dev>
In-Reply-To: <589973@nixpkgs.nixlore.dev>
References: <589973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589973/commits/45c59bc52bf2ffb89fbf13f9dc28f9b3cd5991bd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wa/warzone2100/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index c208e2c85c95..98a1d039783d 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -115,6 +115,9 @@ stdenv.mkDerivation (finalAttrs: {
                       --replace "which %s" "${which}/bin/which %s"
     substituteInPlace CMakeLists.txt \
       --replace-fail "CONFIGURE_WZ_COMPILER_WARNINGS()" ""
+    # abseil (via protobuf) requires the C++ standard it was built with (C++20)
+    substituteInPlace 3rdparty/GameNetworkingSockets/src/CMakeLists.txt \
+      --replace-fail "PRIVATE cxx_std_17" "PRIVATE cxx_std_20"
   '';
 
   cmakeFlags = [
