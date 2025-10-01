From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] symengine: doCheck on aarch64-darwin
Date: Wed, 01 Oct 2025 05:36:48 +0000
Message-ID: <447644.patch.f3ec57b3c7d8@nixpkgs.nixlore.dev>
In-Reply-To: <447644@nixpkgs.nixlore.dev>
References: <447644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447644/commits/f3ec57b3c7d8621b84a2bc8aee2730e1342bfe53
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/symengine/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/symengine/package.nix b/pkgs/by-name/sy/symengine/package.nix
index 8109d41bdb43..874b57acf1dc 100644
--- a/pkgs/by-name/sy/symengine/package.nix
+++ b/pkgs/by-name/sy/symengine/package.nix
@@ -40,8 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" withShared)
   ];
 
-  # error: unrecognized instruction mnemonic, did you mean: bit, cnt, hint, ins, not?
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+  doCheck = true;
 
   meta = {
     description = "Fast symbolic manipulation library";
