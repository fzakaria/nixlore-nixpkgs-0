From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lager: 0.1.2 -> 0.1.3
Date: Wed, 25 Feb 2026 21:26:42 +0000
Message-ID: <494158.patch.8484233a395f@nixpkgs.nixlore.dev>
In-Reply-To: <494158@nixpkgs.nixlore.dev>
References: <494158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494158/commits/8484233a395f40807182e3452a67c35c6b327251
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lager 0.1.3 has been released and now builds against Boost 1.89
without needing to be patched.

https://github.com/arximboldi/lager/compare/refs/tags/v0.1.2...refs/tags/v0.1.3
---
 pkgs/by-name/la/lager/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
index d4444c1c0448..ef1457d52975 100644
--- a/pkgs/by-name/la/lager/package.nix
+++ b/pkgs/by-name/la/lager/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   boost,
   cereal,
@@ -14,24 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lager";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "arximboldi";
     repo = "lager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ssGBQu8ba798MSTtJeCBE3WQ7AFfvSGLhZ7WBYHEgfw=";
+    hash = "sha256-xJxLLvOQxti0s1Lr1EWqYiuJLoHkSOUHiz5COnE5aog=";
   };
 
-  patches = lib.optionals finalAttrs.finalPackage.doCheck [
-    # https://github.com/arximboldi/lager/pull/233
-    (fetchpatch {
-      name = "Stop-using-Boost-system.patch";
-      url = "https://github.com/arximboldi/lager/commit/0eb1d3d3a6057723c5b57b3e0ee3e41924ff419a.patch";
-      hash = "sha256-peGpuyuCznCDqYo+9zk1FytLV+a6Um8fvjLmrm7Y2CI=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [ cmake ];
