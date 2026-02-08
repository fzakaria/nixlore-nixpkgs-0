From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] wget: split man & info outputs
Date: Sun, 08 Feb 2026 21:46:29 +0000
Message-ID: <488500.patch.4b97454f45c3@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/4b97454f45c34fb5c5ec729aa4b5b8d35f000907
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wget/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wg/wget/package.nix b/pkgs/by-name/wg/wget/package.nix
index 0debae3460e7..f49dbaa45108 100644
--- a/pkgs/by-name/wg/wget/package.nix
+++ b/pkgs/by-name/wg/wget/package.nix
@@ -67,6 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-included-regex"
   ];
 
+  outputs = [
+    "out"
+    "man"
+    "info"
+  ];
+
   preBuild = ''
     # avoid runtime references to build-only depends
     make -C src version.c
