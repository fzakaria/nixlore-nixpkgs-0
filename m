From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxklavier: enable strictDeps
Date: Mon, 13 Apr 2026 13:56:19 +0000
Message-ID: <509583.patch.72d67dad8d0d@nixpkgs.nixlore.dev>
In-Reply-To: <509583@nixpkgs.nixlore.dev>
References: <509583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509583/commits/72d67dad8d0d001ff05cdc1056da5b6d160d5e5f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxklavier/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libxklavier/package.nix b/pkgs/by-name/li/libxklavier/package.nix
index 2c0dff5adffb..26d48fc5dc05 100644
--- a/pkgs/by-name/li/libxklavier/package.nix
+++ b/pkgs/by-name/li/libxklavier/package.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation rec {
     isocodes
   ];
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -66,6 +70,8 @@ stdenv.mkDerivation rec {
     gobject-introspection
   ];
 
+  strictDeps = true;
+
   preAutoreconf = ''
     export NOCONFIGURE=1
     gtkdocize
