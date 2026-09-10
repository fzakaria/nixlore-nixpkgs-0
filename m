From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ath9k-htc-blobless-firmware{,-unstable}: fix build by switching to gcc14Stdenv
Date: Thu, 10 Sep 2026 13:35:11 +0000
Message-ID: <561916.patch.9653094d395b@nixpkgs.nixlore.dev>
In-Reply-To: <561916@nixpkgs.nixlore.dev>
References: <561916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561916/commits/9653094d395b52e97a474818d70159f81778cd2d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 4b70e7e0acd9..1729ecaed4be 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -8,13 +8,14 @@
   perl,
   writeScript,
   enableUnstable ? false,
+  gcc14Stdenv,
 }:
 
 let
   stableVersion = "1.4.0";
 in
 
-stdenv.mkDerivation (finalAttrs: {
+gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "ath9k-htc-blobless-firmware";
   version = if enableUnstable then "${stableVersion}-unstable-2022-05-22" else stableVersion;
 
