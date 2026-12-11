From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] gpxlab: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:36 +0000
Message-ID: <600694.patch.29a1c5444be6@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/29a1c5444be61af427ec375a8ab87fd1302248d5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpxlab/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gp/gpxlab/package.nix b/pkgs/by-name/gp/gpxlab/package.nix
index db43c9bd27cf..89b46e456a65 100644
--- a/pkgs/by-name/gp/gpxlab/package.nix
+++ b/pkgs/by-name/gp/gpxlab/package.nix
@@ -16,12 +16,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "080vnwcciqblfrbfyz9gjhl2lqw1hkdpbgr5qfrlyglkd4ynjd84";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     qt5.qmake
     qt5.qttools
     qt5.wrapQtAppsHook
   ];
 
+  buildInputs = [ qt5.qtbase ];
+
   preConfigure = ''
     lrelease GPXLab/locale/*.ts
   '';
