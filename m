From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpw: fix cmake 4 compatibility
Date: Wed, 22 Oct 2025 18:04:39 +0000
Message-ID: <454631.patch.8358b392b19d@nixpkgs.nixlore.dev>
In-Reply-To: <454631@nixpkgs.nixlore.dev>
References: <454631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454631/commits/8358b392b19dcb08ad81c9559f81099e04bd0f31
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpw/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mp/mpw/package.nix b/pkgs/by-name/mp/mpw/package.nix
index 495b1384b873..753d03b1b69e 100644
--- a/pkgs/by-name/mp/mpw/package.nix
+++ b/pkgs/by-name/mp/mpw/package.nix
@@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
     substituteInPlace mpw-cli-tests \
       --replace '/usr/bin/env bash' ${stdenv.shell} \
       --replace ./mpw ./build/mpw
+
+    # See https://github.com/NixOS/nixpkgs/issues/445447
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required( VERSION 3.0.2 )' \
+      'cmake_minimum_required( VERSION 3.10 )'
   '';
 
   cmakeFlags = [
