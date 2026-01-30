From: "iWisp360" <114373500+iWisp360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harmonoid: 0.3.10 -> 0.3.21
Date: Fri, 30 Jan 2026 20:56:42 +0000
Message-ID: <485465.patch.ab7c4d6ef258@nixpkgs.nixlore.dev>
In-Reply-To: <485465@nixpkgs.nixlore.dev>
References: <485465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485465/commits/ab7c4d6ef2585119485d50d0bd4162e591433723
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also adds support for aarch64-linux

(cherry picked from commit 66014ce1bbe88461c4a989edda6c8b3d5595b4fd)
---
 pkgs/by-name/ha/harmonoid/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/harmonoid/package.nix b/pkgs/by-name/ha/harmonoid/package.nix
index 599b30fe749c..99e6a02ca5bf 100644
--- a/pkgs/by-name/ha/harmonoid/package.nix
+++ b/pkgs/by-name/ha/harmonoid/package.nix
@@ -16,11 +16,12 @@
   mpv-unwrapped,
 }:
 let
-  version = "0.3.10";
+  version = "0.3.21";
   url_base = "https://github.com/alexmercerind2/harmonoid-releases/releases/download/v${version}";
   url =
     rec {
       x86_64-linux = "${url_base}/harmonoid-linux-x86_64.tar.gz";
+      aarch64-linux = "${url_base}/harmonoid-linux-aarch64.tar.gz";
       x86_64-darwin = "${url_base}/harmonoid-macos-universal.dmg";
       aarch64-darwin = x86_64-darwin;
     }
@@ -28,8 +29,9 @@ let
       or (throw "${stdenv.hostPlatform.system} is an unsupported platform");
   hash =
     rec {
-      x86_64-linux = "sha256-GTF9KrcTolCc1w/WT0flwlBCBitskFPaJuNUdxCW9gs=";
-      x86_64-darwin = "sha256-7qcUnYBasUqisEW56fq4JGgojBmfqycrDIMpCCWLxlc=";
+      x86_64-linux = "sha256-RZDRb/afXbalNbLBGaQgx5Qd4UEbNrvIsa3h+e6osJE=";
+      aarch64-linux = "sha256-1ys7uyCjXe4IBeXRk8mFjqmP9OottNefQrrtTkxq/qU=";
+      x86_64-darwin = "sha256-mo7Rj6c89KZrsL29i99x4E7b6soWlGUsC6KpSB7y5iY=";
       aarch64-darwin = x86_64-darwin;
     }
     .${stdenv.hostPlatform.system};
@@ -90,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ ivyfanchiang ];
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
       "x86_64-darwin"
       "aarch64-darwin"
     ];
