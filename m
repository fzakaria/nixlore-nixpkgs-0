From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] enlightenment.ecrire: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:53:50 +0000
Message-ID: <600717.patch.a857b0ec2196@nixpkgs.nixlore.dev>
In-Reply-To: <600717@nixpkgs.nixlore.dev>
References: <600717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600717/commits/a857b0ec219633dea91a98152a112824a73fa500
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/ecrire/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/enlightenment/ecrire/default.nix b/pkgs/desktops/enlightenment/ecrire/default.nix
index 8d90423c3212..b2a5abc3ebfb 100644
--- a/pkgs/desktops/enlightenment/ecrire/default.nix
+++ b/pkgs/desktops/enlightenment/ecrire/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  gettext,
   meson,
   ninja,
   pkg-config,
@@ -18,7 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2WRZh5DVsmdn4ht9vAnKFoZ/Uw1Q+jY8dpT9PFCZX98=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
