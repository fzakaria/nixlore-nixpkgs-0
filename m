From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libnspsl: devendor publicsuffix-list
Date: Tue, 09 Dec 2025 10:18:44 +0000
Message-ID: <469252.patch.dc4130069421@nixpkgs.nixlore.dev>
In-Reply-To: <469252@nixpkgs.nixlore.dev>
References: <469252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469252/commits/dc41300694215304f832995441f03a231fb66274
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnspsl/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libnspsl/package.nix b/pkgs/by-name/li/libnspsl/package.nix
index a7905669ef5d..7206b5358b44 100644
--- a/pkgs/by-name/li/libnspsl/package.nix
+++ b/pkgs/by-name/li/libnspsl/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   netsurf-buildsystem,
+  publicsuffix-list,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NoTOwy9VXa7UMZk+C/bL2TdPbJCERiN+CJ8LYdaUrIA=";
   };
 
+  postPatch = ''
+    rm public_suffix_list.dat
+    ln -s ${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat public_suffix_list.dat
+  '';
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ netsurf-buildsystem ];
