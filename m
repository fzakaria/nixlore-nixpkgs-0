From: "Nikita Rudenko" <rudenkornk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libp11: 0.4.18 -> 0.4.21
Date: Sun, 06 Sep 2026 19:04:58 +0000
Message-ID: <560647.patch.12e2ac7e013d@nixpkgs.nixlore.dev>
In-Reply-To: <560647@nixpkgs.nixlore.dev>
References: <560647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560647/commits/12e2ac7e013d9554ff1c62858de82558d441ca5a
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking/networkmanager.nix | 11 -----------
 pkgs/by-name/li/libp11/package.nix        |  4 ++--
 2 files changed, 2 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
index 9177b9691ac8..b6581f244841 100644
--- a/nixos/tests/networking/networkmanager.nix
+++ b/nixos/tests/networking/networkmanager.nix
@@ -401,17 +401,6 @@ let
               driver = "nl80211";
               pkcs11 = {
                 enable = true;
-                package = pkgs.libp11.overrideAttrs {
-                  # TODO: Remove this override once a libp11 release includes the fix for
-                  # https://github.com/OpenSC/libp11/issues/672
-                  version = "0.4.21-unstable-2026-08-19";
-                  src = pkgs.fetchFromGitHub {
-                    owner = "OpenSC";
-                    repo = "libp11";
-                    rev = "e72a2014eb078c7b784e2a9be3e7abd3dce8fd5a";
-                    hash = "sha256-V9ZRPUJp2FkK+Zb/qYC13SDE7+oyJ/hlnO/XEN2zDD8=";
-                  };
-                };
               };
             };
           };
diff --git a/pkgs/by-name/li/libp11/package.nix b/pkgs/by-name/li/libp11/package.nix
index 62d90524f21a..eaec2778f853 100644
--- a/pkgs/by-name/li/libp11/package.nix
+++ b/pkgs/by-name/li/libp11/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libp11";
-  version = "0.4.18";
+  version = "0.4.21";
 
   src = fetchFromGitHub {
     owner = "OpenSC";
     repo = "libp11";
     rev = "${pname}-${version}";
-    sha256 = "sha256-bvVUiv8y5c0P9fHAFs1JX3V7xsorbKUmm0qt3l2SoQQ=";
+    sha256 = "sha256-Tqc9PJsVBmq1Qy+YQVmSiD2Yb7ppif5pJ7uRHyTlqQ8=";
   };
 
   configureFlags = [
