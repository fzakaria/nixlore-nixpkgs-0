From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-zj-58: fix build
Date: Sat, 17 Jan 2026 12:47:21 +0000
Message-ID: <481014.patch.9b0a1b1f2472@nixpkgs.nixlore.dev>
In-Reply-To: <481014@nixpkgs.nixlore.dev>
References: <481014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481014/commits/9b0a1b1f247299e5bde478973c430187283a7856
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exclude incompatible-pointer-types by setting env.NIX_CFLAGS_COMPILE
---
 pkgs/by-name/cu/cups-zj-58/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cu/cups-zj-58/package.nix b/pkgs/by-name/cu/cups-zj-58/package.nix
index 6fa17f917d15..73d0cd229104 100644
--- a/pkgs/by-name/cu/cups-zj-58/package.nix
+++ b/pkgs/by-name/cu/cups-zj-58/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
     --replace-fail "cmake_minimum_required ( VERSION 3.0 )" "cmake_minimum_required ( VERSION 3.10 )"
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   installPhase = ''
     install -D ppd/zj80.ppd $out/share/cups/model/zjiang/zj80.ppd
     install -D ppd/zj58.ppd $out/share/cups/model/zjiang/zj58.ppd
