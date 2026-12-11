From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] enlightenment.ephoto: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:53:52 +0000
Message-ID: <600717.patch.15d9de8c809b@nixpkgs.nixlore.dev>
In-Reply-To: <600717@nixpkgs.nixlore.dev>
References: <600717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600717/commits/15d9de8c809be96adfb25dc4467682314fdd8940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/ephoto/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/enlightenment/ephoto/default.nix b/pkgs/desktops/enlightenment/ephoto/default.nix
index 768f99e1ffa2..25685c6d8b92 100644
--- a/pkgs/desktops/enlightenment/ephoto/default.nix
+++ b/pkgs/desktops/enlightenment/ephoto/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  gettext,
   meson,
   ninja,
   pkg-config,
@@ -18,7 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Nrxz884b+cYGYw0AMdFimhFZEeeLeW/R+QMitYhmcNM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
