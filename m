From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-periphery: 2.5.1 -> 2.5.2
Date: Wed, 04 Nov 2026 18:36:27 +0000
Message-ID: <583280.patch.e64cf9ee720d@nixpkgs.nixlore.dev>
In-Reply-To: <583280@nixpkgs.nixlore.dev>
References: <583280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583280/commits/e64cf9ee720de0419b8de2c8b3c94f05d15f3bd9
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix outputs
---
 pkgs/by-name/c-/c-periphery/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/c-/c-periphery/package.nix b/pkgs/by-name/c-/c-periphery/package.nix
index cfaee1a53f8f..5c279878dc9c 100644
--- a/pkgs/by-name/c-/c-periphery/package.nix
+++ b/pkgs/by-name/c-/c-periphery/package.nix
@@ -7,21 +7,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-periphery";
-  version = "2.5.1";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "vsergeev";
     repo = "c-periphery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IqQ9gmbh/bkQ6fwYegPPvqpHPTD9TJDQV7sPxuDNw7k=";
+    hash = "sha256-SojZS/qN+c78wMv8YUhtebDVst18i0qcTJ1WbMY6dbg=";
   };
 
-  outputs = [
-    "dev"
-    "lib"
-    "out"
-  ];
-
   postPatch = ''
     substituteInPlace src/libperiphery.pc.in \
       --replace '=''${prefix}/' '=' \
