From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zenoh: fix pname for pythonMetadataCheckPhase
Date: Sun, 16 Aug 2026 20:01:40 +0000
Message-ID: <553422.patch.1b037777b5c0@nixpkgs.nixlore.dev>
In-Reply-To: <553422@nixpkgs.nixlore.dev>
References: <553422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553422/commits/1b037777b5c0cdf06cfa797426ae5f949a4a998f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix https://hydra.nixos.org/build/338779552/log/tail

ref. https://github.com/eclipse-zenoh/zenoh-python/blob/1.9.0/pyproject.toml#L22

while here switch to finalAttrs and tag
---
 pkgs/development/python-modules/zenoh/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zenoh/default.nix b/pkgs/development/python-modules/zenoh/default.nix
index c74b906ce3a5..a5a9f2393097 100644
--- a/pkgs/development/python-modules/zenoh/default.nix
+++ b/pkgs/development/python-modules/zenoh/default.nix
@@ -7,20 +7,20 @@
   rustc,
 }:
 
-buildPythonPackage rec {
-  pname = "zenoh";
+buildPythonPackage (finalAttrs: {
+  pname = "eclipse-zenoh";
   version = "1.9.0"; # nixpkgs-update: no auto update
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-python";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-rKWbJti5bgwAfc8LpQFsU6KhhcWyWAwOX+SF1UAGRbk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src pname version;
+    inherit (finalAttrs) src pname version;
     hash = "sha256-g7Om2QvlbwVmB0wGcbuafUELh53IJ2uM+miHyzBKQQI=";
   };
 
@@ -44,4 +44,4 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [ markuskowa ];
   };
-}
+})
