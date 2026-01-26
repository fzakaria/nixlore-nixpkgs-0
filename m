From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.furo: allow use of nodejs to be overridden
Date: Mon, 26 Jan 2026 21:27:49 +0000
Message-ID: <484157.patch.064df41a1b26@nixpkgs.nixlore.dev>
In-Reply-To: <484157@nixpkgs.nixlore.dev>
References: <484157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484157/commits/064df41a1b26f724fe8d3bd68a77bf3f2e62563f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/furo/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/furo/default.nix b/pkgs/development/python-modules/furo/default.nix
index 811e68e67f6d..1ad0b5b936e4 100644
--- a/pkgs/development/python-modules/furo/default.nix
+++ b/pkgs/development/python-modules/furo/default.nix
@@ -14,6 +14,7 @@
   sphinx,
   sphinx-basic-ng,
   unzip,
+  useWebNative ? (lib.meta.availableOn stdenv.buildPlatform nodejs),
 }:
 
 let
@@ -76,7 +77,7 @@ let
     '';
   };
 
-  web = if (lib.meta.availableOn stdenv.buildPlatform nodejs) then web-native else web-bin;
+  web = if useWebNative then web-native else web-bin;
 in
 
 buildPythonPackage rec {
