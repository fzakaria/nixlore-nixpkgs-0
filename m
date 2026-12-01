From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.pysmbc: unbreak on darwin
Date: Tue, 01 Dec 2026 08:58:18 +0000
Message-ID: <596021.patch.2fceabf8174c@nixpkgs.nixlore.dev>
In-Reply-To: <596021@nixpkgs.nixlore.dev>
References: <596021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596021/commits/2fceabf8174c6d4f6e72cd8006105410c5e62042
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/development/python-modules/pysmbc/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysmbc/default.nix b/pkgs/development/python-modules/pysmbc/default.nix
index d4145b6b9adb..94a0767fd768 100644
--- a/pkgs/development/python-modules/pysmbc/default.nix
+++ b/pkgs/development/python-modules/pysmbc/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   samba,
   pkg-config,
-  stdenv, # for meta.broken
 }:
 
 buildPythonPackage rec {
@@ -31,7 +30,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/hamano/pysmbc";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ fab ];
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
