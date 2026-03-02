From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] libre-franklin: add doc output
Date: Mon, 02 Mar 2026 05:54:36 +0000
Message-ID: <495715.patch.6766871eaa52@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715/commits/6766871eaa521158ca05a46e2fbf01ac34e0eca3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-franklin/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libre-franklin/package.nix b/pkgs/by-name/li/libre-franklin/package.nix
index f7994fa6ff9b..48820b374746 100644
--- a/pkgs/by-name/li/libre-franklin/package.nix
+++ b/pkgs/by-name/li/libre-franklin/package.nix
@@ -16,6 +16,11 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-GR1KHiQ1lTOmU8eAPR2pxUlMpWiW2EDMG78VDjELxDU=";
   };
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   nativeBuildInputs = [ installFonts ];
 
   # Same fonts as fonts/OTF, so install only the OTF versions
@@ -26,7 +31,7 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/doc/${pname}-${version} README.md FONTLOG.txt
+    install -m444 -Dt $doc/share/doc/${pname}-${version} README.md FONTLOG.txt
 
     runHook postInstall
   '';
