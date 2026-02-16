From: "yihuang" <yi.codeplayer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlaplus18: add tla+ community contrib libraries
Date: Mon, 16 Feb 2026 08:37:14 +0000
Message-ID: <490970.patch.e858a916c23b@nixpkgs.nixlore.dev>
In-Reply-To: <490970@nixpkgs.nixlore.dev>
References: <490970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490970/commits/e858a916c23be392d0ee1caa501423766e598fe1
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlaplus18/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlaplus18/package.nix b/pkgs/by-name/tl/tlaplus18/package.nix
index c70e05526a28..2c02ae020d6b 100644
--- a/pkgs/by-name/tl/tlaplus18/package.nix
+++ b/pkgs/by-name/tl/tlaplus18/package.nix
@@ -9,10 +9,15 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlaplus";
   version = "1.8.0";
+  version-contrib = "202601200755";
 
   src = fetchurl {
     url = "https://github.com/tlaplus/tlaplus/releases/download/v${finalAttrs.version}/tla2tools.jar";
-    sha256 = "sha256-OXgpd1xuyvhveunlybBi/N6jnxtp/J8Kmp8PYX3eSZ4=";
+    sha256 = "sha256-I4G9fTqK8pbh9gEtBJ/xPYUAa9FnDm9bFVX0u1v3nL8=";
+  };
+  src-contrib = fetchurl {
+    url = "https://github.com/tlaplus/CommunityModules/releases/download/${finalAttrs.version-contrib}/CommunityModules-deps.jar";
+    sha256 = "sha256-W3u22U6hzP3SYRcWuBQwII9wm0k657Tzn6fLhqYCky4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -21,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     mkdir -p $out/share/java $out/bin
     cp $src $out/share/java/tla2tools.jar
+    cp ${finalAttrs.src-contrib} $out/share/java/CommunityModules-deps.jar
 
     makeWrapper ${jre}/bin/java $out/bin/tlc \
       --add-flags "-XX:+UseParallelGC -cp $out/share/java/tla2tools.jar tlc2.TLC"
