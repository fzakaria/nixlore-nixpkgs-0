From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mc: add out & man outputs
Date: Wed, 21 Jan 2026 10:57:13 +0000
Message-ID: <482243.patch.8147130a5187@nixpkgs.nixlore.dev>
In-Reply-To: <482243@nixpkgs.nixlore.dev>
References: <482243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482243/commits/8147130a5187a5008fa1b2878592f07b5c8108a3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mc/mc/package.nix b/pkgs/by-name/mc/mc/package.nix
index 3d67cad87cc6..9b0e35b1a75b 100644
--- a/pkgs/by-name/mc/mc/package.nix
+++ b/pkgs/by-name/mc/mc/package.nix
@@ -73,6 +73,11 @@ stdenv.mkDerivation rec {
     "--disable-configure-args"
   ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   postPatch = ''
     substituteInPlace src/filemanager/ext.c \
       --replace /bin/rm ${coreutils}/bin/rm
