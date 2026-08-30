From: "Giel van Schijndel" <giel@mortis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hash-slinger: fix $PATH to make 'openssl' discoverable for it
Date: Sun, 30 Aug 2026 05:57:11 +0000
Message-ID: <557916.patch.8be3c8cc3e73@nixpkgs.nixlore.dev>
In-Reply-To: <557916@nixpkgs.nixlore.dev>
References: <557916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557916/commits/8be3c8cc3e739ac46d184f9c8b8576adb029a00d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this it depends on the user injecting openssl in PATH when
attempting to use the 'tlsa --create --certificate $localFile' option.

(cherry picked from commit 812dcda57399d68da994b8c5f22e2e1bb7f4b2ef)
---
 pkgs/by-name/ha/hash-slinger/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/hash-slinger/package.nix b/pkgs/by-name/ha/hash-slinger/package.nix
index 2e3f6c89130b..2b4eb5406dec 100644
--- a/pkgs/by-name/ha/hash-slinger/package.nix
+++ b/pkgs/by-name/ha/hash-slinger/package.nix
@@ -5,6 +5,7 @@
   python3,
   unbound,
   libreswan,
+  openssl,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,6 +22,7 @@ stdenv.mkDerivation rec {
   pythonPath = with python3.pkgs; [
     dnspython
     m2crypto
+    openssl
     python-gnupg
     pyunbound
   ];
