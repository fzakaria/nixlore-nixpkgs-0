From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] rusty-psn{,-gui}: fix build
Date: Sat, 14 Nov 2026 01:43:55 +0000
Message-ID: <587931.patch.8c902fd568e9@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/8c902fd568e98eec853d0ac78ef795f4ba91a1a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rusty-psn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rusty-psn/package.nix b/pkgs/by-name/ru/rusty-psn/package.nix
index de2f673c8d20..c86f701661a8 100644
--- a/pkgs/by-name/ru/rusty-psn/package.nix
+++ b/pkgs/by-name/ru/rusty-psn/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   makeDesktopItem,
   copyDesktopItems,
   pkg-config,
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
   ]
   ++ lib.optionals withGui [
