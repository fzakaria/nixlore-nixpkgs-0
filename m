From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] memtest86plus: add nixosTests.systemd-boot.memtest86 to tests
Date: Thu, 27 Nov 2025 06:21:19 +0000
Message-ID: <465509.patch.b4b8da315265@nixpkgs.nixlore.dev>
In-Reply-To: <465509@nixpkgs.nixlore.dev>
References: <465509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465509/commits/b4b8da3152652f1ad79736ea7684a483d7a293ea
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtest86plus/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/memtest86plus/package.nix b/pkgs/by-name/me/memtest86plus/package.nix
index 0822e4605e21..cbdeb15fd66b 100644
--- a/pkgs/by-name/me/memtest86plus/package.nix
+++ b/pkgs/by-name/me/memtest86plus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm0444 mt86plus $out/mt86plus.efi
   '';
 
+  passthru.tests.systemd-boot-memtest = nixosTests.systemd-boot.memtest86;
+
   meta = {
     homepage = "https://www.memtest.org/";
     description = "Tool to detect memory errors";
