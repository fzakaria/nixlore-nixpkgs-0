From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e2fsprogs: fix static build
Date: Wed, 16 Jul 2025 04:35:57 +0000
Message-ID: <425678.patch.784e64c7c0c8@nixpkgs.nixlore.dev>
In-Reply-To: <425678@nixpkgs.nixlore.dev>
References: <425678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425678/commits/784e64c7c0c8d0e2ae7d3ac2fe76bf04334db646
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e2/e2fsprogs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
index b50d99f801e3..419ef5f90afe 100644
--- a/pkgs/by-name/e2/e2fsprogs/package.nix
+++ b/pkgs/by-name/e2/e2fsprogs/package.nix
@@ -81,6 +81,9 @@ stdenv.mkDerivation rec {
       "--disable-e2initrd-helper"
     ];
 
+  NIX_LDFLAGS =
+    if stdenv.hostPlatform.isStatic then "-lz -lbz2 -llzma -lcrypto -lxml2 -lzstd" else null;
+
   nativeCheckInputs = [ buildPackages.perl ];
   doCheck = true;
 
