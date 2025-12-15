From: "YvesStraten" <yves.straten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigil: fix checkpoints
Date: Mon, 15 Dec 2025 07:47:46 +0000
Message-ID: <470947.patch.ba1c68d8f0d7@nixpkgs.nixlore.dev>
In-Reply-To: <470947@nixpkgs.nixlore.dev>
References: <470947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470947/commits/ba1c68d8f0d7e7cb7f321b57e2f4c5f14386d891
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ff6488a7296cd8374c011b609d52273e5d96566)
---
 pkgs/by-name/si/sigil/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sigil/package.nix b/pkgs/by-name/si/sigil/package.nix
index 5e4cedcb7d21..c4621c07690c 100644
--- a/pkgs/by-name/si/sigil/package.nix
+++ b/pkgs/by-name/si/sigil/package.nix
@@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-cKnWAVLScPZYNAFOiXaoHSXMl3YNOh6zmEryILaOR4w=";
   };
 
-  pythonPath = with python3Packages; [ lxml ];
+  pythonPath = with python3Packages; [
+    lxml
+    dulwich
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -37,6 +40,7 @@ stdenv.mkDerivation rec {
     qt6.qtwebengine
     qt6.qtsvg
     python3Packages.lxml
+    python3Packages.dulwich
   ];
 
   prePatch = ''
