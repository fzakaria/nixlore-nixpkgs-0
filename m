From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] libre-franklin: use installFonts hook
Date: Mon, 02 Mar 2026 05:54:27 +0000
Message-ID: <495715.patch.59d3456d27e0@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715/commits/59d3456d27e0a9254206e8fb9385138f35725910
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-franklin/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libre-franklin/package.nix b/pkgs/by-name/li/libre-franklin/package.nix
index 876d8e67b36a..f7994fa6ff9b 100644
--- a/pkgs/by-name/li/libre-franklin/package.nix
+++ b/pkgs/by-name/li/libre-franklin/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -15,10 +16,16 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-GR1KHiQ1lTOmU8eAPR2pxUlMpWiW2EDMG78VDjELxDU=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
+  # Same fonts as fonts/OTF, so install only the OTF versions
+  preInstall = ''
+    rm -r fonts/TTF
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/fonts/opentype */OTF/*.otf
     install -m444 -Dt $out/share/doc/${pname}-${version} README.md FONTLOG.txt
 
     runHook postInstall
