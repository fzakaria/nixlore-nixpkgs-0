From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] liberation-sans-narrow: use installFonts hook
Date: Mon, 02 Mar 2026 05:54:28 +0000
Message-ID: <495715.patch.73cf49e5be0e@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715/commits/73cf49e5be0eac1b7bfbcc02246daae2e05c398b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liberation-sans-narrow/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liberation-sans-narrow/package.nix b/pkgs/by-name/li/liberation-sans-narrow/package.nix
index df0a8e8f080c..cf0272ffe0c0 100644
--- a/pkgs/by-name/li/liberation-sans-narrow/package.nix
+++ b/pkgs/by-name/li/liberation-sans-narrow/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fontforge,
   python3,
+  installFonts,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,12 +20,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     fontforge
+    installFonts
     python3
   ];
 
   installPhase = ''
     runHook preInstall
-    find . -name '*Narrow*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
     install -m444 -Dt $out/doc/${pname}-${version} AUTHORS ChangeLog COPYING License.txt README.rst
     runHook postInstall
   '';
