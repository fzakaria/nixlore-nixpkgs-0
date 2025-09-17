From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxgw-wenkai-screen: add mono version
Date: Wed, 17 Sep 2025 05:39:31 +0000
Message-ID: <443663.patch.81830239aefb@nixpkgs.nixlore.dev>
In-Reply-To: <443663@nixpkgs.nixlore.dev>
References: <443663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443663/commits/81830239aefb3235b7fb76872e067d9b4f79eb9d
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxgw-wenkai-screen/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix b/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix
index 9c02ea875899..a14b302eadae 100644
--- a/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix
+++ b/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix
@@ -8,16 +8,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lxgw-wenkai-screen";
   version = "1.520";
 
-  src = fetchurl {
-    url = "https://github.com/lxgw/LxgwWenKai-Screen/releases/download/v${finalAttrs.version}/LXGWWenKaiScreen.ttf";
-    hash = "sha256-AxTlH8AZBu66WNbjv45cAuFRrItUeElEvyorEkXKQe4=";
-  };
+  srcs = [
+    (fetchurl {
+      url = "https://github.com/lxgw/LxgwWenKai-Screen/releases/download/v${finalAttrs.version}/LXGWWenKaiScreen.ttf";
+      hash = "sha256-AxTlH8AZBu66WNbjv45cAuFRrItUeElEvyorEkXKQe4=";
+    })
+    (fetchurl {
+      url = "https://github.com/lxgw/LxgwWenKai-Screen/releases/download/v${finalAttrs.version}/LXGWWenKaiMonoScreen.ttf";
+      hash = "sha256-hyud3lwGi2W45bnz6qz1ovZuvR3bg6xhDdgXXIVjwsI=";
+    })
+  ];
 
   dontUnpack = true;
 
   installPhase = ''
     runHook preInstall
-    install -Dm644 "$src" "$out/share/fonts/truetype/LXGWWenKaiScreen.ttf"
+    for ttf in $srcs; do
+      install -Dm644 -T "$ttf" "$out/share/fonts/truetype/$(stripHash "$ttf")"
+    done
     runHook postInstall
   '';
 
