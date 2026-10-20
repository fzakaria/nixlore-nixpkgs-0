From: "74k1" <git.t@betsumei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waytator: 1.2.5 -> 1.4.0
Date: Tue, 20 Oct 2026 08:33:09 +0000
Message-ID: <576290.patch.d3f1b3a5d7e4@nixpkgs.nixlore.dev>
In-Reply-To: <576290@nixpkgs.nixlore.dev>
References: <576290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576290/commits/d3f1b3a5d7e4d2e53898b3517a93a825d1eb96ed
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytator/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
index c394d80da3e0..b38c6a8dba0d 100644
--- a/pkgs/by-name/wa/waytator/package.nix
+++ b/pkgs/by-name/wa/waytator/package.nix
@@ -10,10 +10,13 @@
   makeWrapper,
   wl-clipboard,
   fetchFromGitHub,
+  gtk4-layer-shell,
+  wayland-protocols,
+  wayland-scanner,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "waytator";
-  version = "1.2.5";
+  version = "1.4.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,19 +25,24 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "faetalize";
     repo = "waytator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sv7UwNsW+UTIGLDIz4JwRpPU6t5bolsz/n4bO68dDi0=";
+    hash = "sha256-OnEUDSxKJCZsN0v2BV/QQ8ceI4BSaY9LH+QucziY1EA=";
   };
 
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     makeWrapper
+    wayland-scanner
   ];
 
   buildInputs = [
     gtk4
     libadwaita
+    gtk4-layer-shell
+    wayland-protocols
   ];
 
   postFixup = ''
