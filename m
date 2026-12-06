From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libxfce4util: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 14:54:30 +0000
Message-ID: <598331.patch.794bea584cbf@nixpkgs.nixlore.dev>
In-Reply-To: <598331@nixpkgs.nixlore.dev>
References: <598331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598331/commits/794bea584cbf692ea9331978852f6d97b0e08e3e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxfce4util/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libxfce4util/package.nix b/pkgs/by-name/li/libxfce4util/package.nix
index d2c1e5362bc1..90b6874396f7 100644
--- a/pkgs/by-name/li/libxfce4util/package.nix
+++ b/pkgs/by-name/li/libxfce4util/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QlT5ev4NhjR/apbgYQsjrweJ2IqLySozLYLzCAnmkfM=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
     pkg-config
@@ -46,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
     vala # vala bindings require GObject introspection
   ];
 
+  buildInputs = lib.optionals withIntrospection [
+    vala # For vapigen.pc and share/vala/Makefile.vapigen
+  ];
+
   propagatedBuildInputs = [
     glib
   ];
