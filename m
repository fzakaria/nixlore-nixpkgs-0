From: "Giel van Schijndel" <giel@mortis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hash-slinger: fix $PATH to make 'openssl' discoverable for it
Date: Mon, 29 Sep 2025 16:41:49 +0000
Message-ID: <447228.patch.812dcda57399@nixpkgs.nixlore.dev>
In-Reply-To: <447228@nixpkgs.nixlore.dev>
References: <447228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447228/commits/812dcda57399d68da994b8c5f22e2e1bb7f4b2ef
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this it depends on the user injecting openssl in PATH when
attempting to use the 'tlsa --create --certificate $localFile' option.
---
 pkgs/by-name/ha/hash-slinger/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/hash-slinger/package.nix b/pkgs/by-name/ha/hash-slinger/package.nix
index 2cd281fc1565..3e79f81d31c0 100644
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
