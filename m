From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_enchant:_restore_mistakenly=E2=80=90dropped_`unitte?= =?utf-8?q?st-cpp`_dependency?=
Date: Wed, 17 Sep 2025 14:42:42 +0000
Message-ID: <443763.patch.e1f5ee13f0fe@nixpkgs.nixlore.dev>
In-Reply-To: <443763@nixpkgs.nixlore.dev>
References: <443763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443763/commits/e1f5ee13f0fe499f223c5bbe67aaa88ad5db3b6a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: fa355f2ab34d3457d6c0894cb778a50571d83dcb
---
 pkgs/development/libraries/enchant/2.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
index 9fb94552e577..a4b6497b68dc 100644
--- a/pkgs/development/libraries/enchant/2.x.nix
+++ b/pkgs/development/libraries/enchant/2.x.nix
@@ -10,6 +10,7 @@
   hspell,
   nuspell,
   libvoikko,
+  unittest-cpp,
 
   withHspell ? true,
   withAspell ? true,
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
   ];
 
   checkInputs = [
+    unittest-cpp
   ];
 
   # libtool puts these to .la files
