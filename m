From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: patch shebang of xslt-config
Date: Fri, 18 Sep 2026 12:32:31 +0000
Message-ID: <564574.patch.839146b3f875@nixpkgs.nixlore.dev>
In-Reply-To: <564574@nixpkgs.nixlore.dev>
References: <564574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564574/commits/839146b3f875a12cadccce0c50e07ee0c9e6f691
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxslt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libxslt/package.nix b/pkgs/by-name/li/libxslt/package.nix
index e0303ba11235..f8a8fafced82 100644
--- a/pkgs/by-name/li/libxslt/package.nix
+++ b/pkgs/by-name/li/libxslt/package.nix
@@ -75,6 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  preFixup = ''
+    # xslt-config will end up in $dev, so we must patch its shebangs for the build host
+    patchShebangs --build $bin/bin/xslt-config
+  '';
+
   postFixup = ''
     moveToOutput bin/xslt-config "$dev"
     moveToOutput lib/xsltConf.sh "$dev"
