From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] qiec104: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:40 +0000
Message-ID: <600694.patch.ab857e54a733@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/ab857e54a73316e59cb882606820ad4f3ce4bf41
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qiec104/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/qi/qiec104/package.nix b/pkgs/by-name/qi/qiec104/package.nix
index c16a39f29664..4abe7d71c57c 100644
--- a/pkgs/by-name/qi/qiec104/package.nix
+++ b/pkgs/by-name/qi/qiec104/package.nix
@@ -18,12 +18,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/kIAWxeJATKSEqXfRA3/6+TbHVeaIWZqsMYumvj2OuU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     qt5.qmake
     qt5.wrapQtAppsHook
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux copyDesktopItems;
 
+  buildInputs = [ qt5.qtbase ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "qiec104";
