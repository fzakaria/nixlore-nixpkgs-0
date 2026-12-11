From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] trimage: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:50:51 +0000
Message-ID: <600716.patch.685b1d826d37@nixpkgs.nixlore.dev>
In-Reply-To: <600716@nixpkgs.nixlore.dev>
References: <600716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600716/commits/685b1d826d3745a839f8ad7a5a3eff3d24dfc5ae
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trimage/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tr/trimage/package.nix b/pkgs/by-name/tr/trimage/package.nix
index 594930775a1c..de1427d20511 100644
--- a/pkgs/by-name/tr/trimage/package.nix
+++ b/pkgs/by-name/tr/trimage/package.nix
@@ -35,12 +35,18 @@ stdenv.mkDerivation {
     hash = "sha256-jdcGGTqr3f3Xnp6thYmASQYiZh9nagLUTmlFnJ5Hqmc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
     qt5.wrapQtAppsHook
   ];
 
+  # Qt platform plugins for the wrapper
+  buildInputs = [ qt5.qtbase ];
+
   dontWrapQtApps = true;
 
   installPhase = ''
