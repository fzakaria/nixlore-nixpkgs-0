From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] spandsp3: add missing libjpeg dependency
Date: Sun, 10 Aug 2025 10:36:05 +0000
Message-ID: <432489.patch.a55e447f6c19@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/a55e447f6c19e420c6de592dcc6c57af814c4a22
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spandsp/3.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/spandsp/3.nix b/pkgs/development/libraries/spandsp/3.nix
index eedc5c38b527..b41a9085e618 100644
--- a/pkgs/development/libraries/spandsp/3.nix
+++ b/pkgs/development/libraries/spandsp/3.nix
@@ -1,6 +1,7 @@
 {
   fetchFromGitHub,
   callPackage,
+  libjpeg,
 }:
 
 (callPackage ./common.nix { }).overrideAttrs (previousAttrs: {
@@ -11,4 +12,8 @@
     rev = "6ec23e5a7e411a22d59e5678d12c4d2942c4a4b6"; # upstream does not seem to believe in tags
     sha256 = "03w0s99y3zibi5fnvn8lk92dggfgrr0mz5255745jfbz28b2d5y7";
   };
+
+  propagatedBuildInputs = previousAttrs.propagatedBuildInputs or [] ++ [
+    libjpeg
+  ];
 })
