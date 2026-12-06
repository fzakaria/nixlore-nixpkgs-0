From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] xfce4-dev-tools: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 14:54:33 +0000
Message-ID: <598331.patch.7c6f045d5271@nixpkgs.nixlore.dev>
In-Reply-To: <598331@nixpkgs.nixlore.dev>
References: <598331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598331/commits/7c6f045d5271e77efd1328ce0623590b39dcaca0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfce4-dev-tools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xf/xfce4-dev-tools/package.nix b/pkgs/by-name/xf/xfce4-dev-tools/package.nix
index aeca6fa97280..a83d2cbe2f3a 100644
--- a/pkgs/by-name/xf/xfce4-dev-tools/package.nix
+++ b/pkgs/by-name/xf/xfce4-dev-tools/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitLab,
   autoreconfHook,
+  bashNonInteractive,
   docbook_xsl,
   libxslt,
   meson,
@@ -30,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eUfNa/9ksLCKtVwBRtHaVl7Yl95tukUaDdoLNfeR+Ew=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     docbook_xsl
@@ -42,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of xdt-autogen and the xfce-* scripts
     python3 # for xdt-gen-visibility
   ];
 
