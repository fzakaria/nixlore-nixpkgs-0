From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twolame: fix Darwin build by setting -std=gnu17
Date: Sun, 19 Apr 2026 10:14:08 +0000
Message-ID: <511342.patch.2870314a0dc4@nixpkgs.nixlore.dev>
In-Reply-To: <511342@nixpkgs.nixlore.dev>
References: <511342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511342/commits/2870314a0dc41a7b7def823cec3554c24ec94ecd
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/tw/twolame/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tw/twolame/package.nix b/pkgs/by-name/tw/twolame/package.nix
index 3f4b9dc077c2..d452f8cb3e53 100644
--- a/pkgs/by-name/tw/twolame/package.nix
+++ b/pkgs/by-name/tw/twolame/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation {
   ];
   buildInputs = [ libsndfile ];
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   doCheck = false; # fails with "../build-scripts/test-driver: line 107: -Mstrict: command not found"
 
   meta = {
