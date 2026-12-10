From: "DerEchteJoghurt" <69429360+DerEchteJoghurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan3: Fixup library path for cmake
Date: Thu, 10 Dec 2026 17:31:48 +0000
Message-ID: <600434.patch.348a3844774e@nixpkgs.nixlore.dev>
In-Reply-To: <600434@nixpkgs.nixlore.dev>
References: <600434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600434/commits/348a3844774e47f88d12bf85b929d3251874b634
X-GitHub-Login: DerEchteJoghurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`_Botan_LIB_PREFIX` points to `-dev` which doesn't contain the library.
---
 pkgs/by-name/bo/botan3/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
index 0964cae4b7b4..b5f7b7daf6e8 100644
--- a/pkgs/by-name/bo/botan3/package.nix
+++ b/pkgs/by-name/bo/botan3/package.nix
@@ -179,6 +179,11 @@ stdenv.mkDerivation (finalAttrs: {
       ln -s botan-*.pc botan.pc || true
     '';
 
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/Botan-*/botan-config.cmake \
+      --replace-fail "\''${_Botan_LIB_PREFIX}/" "$out/lib/"
+  '';
+
   doCheck = true;
 
   passthru.tests = {
