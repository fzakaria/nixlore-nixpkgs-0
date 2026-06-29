From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qmplay2: fix qt5 build
Date: Mon, 29 Jun 2026 03:59:03 +0000
Message-ID: <536524.patch.ff74c564b287@nixpkgs.nixlore.dev>
In-Reply-To: <536524@nixpkgs.nixlore.dev>
References: <536524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536524/commits/ff74c564b2871c4f5ecf54fabe8cd8127e543f77
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag is now required for the Qt5 build to succeed.
---
 pkgs/by-name/qm/qmplay2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 8f146264e58f..f61570428ace 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -105,6 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qttools
   ];
 
+  cmakeFlags = lib.optionals (qtVersion == "5") [
+    (lib.cmakeBool "BUILD_WITH_QT6" false)
+  ];
+
   strictDeps = true;
 
   # Because we think it is better to use only lowercase letters!
