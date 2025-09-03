From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] catch2_3: add spdlog to passthru.tests
Date: Wed, 03 Sep 2025 21:47:25 +0000
Message-ID: <439991.patch.7c2b1111657f@nixpkgs.nixlore.dev>
In-Reply-To: <439991@nixpkgs.nixlore.dev>
References: <439991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439991/commits/7c2b1111657f951ce551fd69473bd9c3d9ad0682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/435366#issuecomment-3255581683
---
 pkgs/by-name/ca/catch2_3/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
index 9723df51be9a..58cb11c64144 100644
--- a/pkgs/by-name/ca/catch2_3/package.nix
+++ b/pkgs/by-name/ca/catch2_3/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   python3,
+  spdlog,
 }:
 
 stdenv.mkDerivation rec {
@@ -55,6 +56,10 @@ stdenv.mkDerivation rec {
     python3
   ];
 
+  passthru.tests = {
+    inherit spdlog;
+  };
+
   meta = {
     description = "Modern, C++-native, test framework for unit-tests";
     homepage = "https://github.com/catchorg/Catch2";
