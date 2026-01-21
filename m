From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yajl: add bin & dev outputs
Date: Wed, 21 Jan 2026 16:00:45 +0000
Message-ID: <482332.patch.f416f4784105@nixpkgs.nixlore.dev>
In-Reply-To: <482332@nixpkgs.nixlore.dev>
References: <482332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482332/commits/f416f4784105e45f2bae09308828e8ab3c91eff3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yajl/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ya/yajl/package.nix b/pkgs/by-name/ya/yajl/package.nix
index 2d10ad86590c..f8f1a3dc0dd7 100644
--- a/pkgs/by-name/ya/yajl/package.nix
+++ b/pkgs/by-name/ya/yajl/package.nix
@@ -31,6 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
+  postFixup = ''
+    moveToOutput bin "''${!outputBin}"
+  '';
+
   meta = {
     description = "Yet Another JSON Library";
     longDescription = ''
