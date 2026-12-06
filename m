From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libxfce4ui: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 14:54:31 +0000
Message-ID: <598331.patch.b71a026c95fa@nixpkgs.nixlore.dev>
In-Reply-To: <598331@nixpkgs.nixlore.dev>
References: <598331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598331/commits/b71a026c95faaabd98c1002332bd96509fb909cb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxfce4ui/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libxfce4ui/package.nix b/pkgs/by-name/li/libxfce4ui/package.nix
index 0a580612e1a0..97b89c2b2aeb 100644
--- a/pkgs/by-name/li/libxfce4ui/package.nix
+++ b/pkgs/by-name/li/libxfce4ui/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NsTrJ2271v8vMMyiEef+4Rs0KBOkSkKPjfoJdgQU0ds=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
     perl
@@ -62,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     libgudev
     libstartup_notification
     xfconf
+  ]
+  ++ lib.optionals withIntrospection [
+    vala # For vapigen.pc and share/vala/Makefile.vapigen
   ];
 
   propagatedBuildInputs = [
