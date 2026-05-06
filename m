From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sushi: add gjs to nativeBuildInputs for gjs-console
Date: Wed, 06 May 2026 17:48:13 +0000
Message-ID: <517385.patch.79ef4c6b7969@nixpkgs.nixlore.dev>
In-Reply-To: <517385@nixpkgs.nixlore.dev>
References: <517385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517385/commits/79ef4c6b7969410afd27c3f3a7e27c7029b2e8e0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sushi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/su/sushi/package.nix b/pkgs/by-name/su/sushi/package.nix
index 714cf91381a0..4ae0392a4f29 100644
--- a/pkgs/by-name/su/sushi/package.nix
+++ b/pkgs/by-name/su/sushi/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     gettext
+    gjs # provides gjs-console at build time
     gobject-introspection
     wrapGAppsHook3
   ];
@@ -77,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  strictDeps = true;
+
   meta = {
     homepage = "https://gitlab.gnome.org/GNOME/sushi";
     changelog = "https://gitlab.gnome.org/GNOME/sushi/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
