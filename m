From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] opkg-utils: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:23:49 +0000
Message-ID: <600699.patch.1f1b9768962b@nixpkgs.nixlore.dev>
In-Reply-To: <600699@nixpkgs.nixlore.dev>
References: <600699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600699/commits/1f1b9768962bb268a2267adeb2513e665ce96fc5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opkg-utils/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/opkg-utils/package.nix b/pkgs/by-name/op/opkg-utils/package.nix
index dcc649aa75bf..b13e4ec73ca5 100644
--- a/pkgs/by-name/op/opkg-utils/package.nix
+++ b/pkgs/by-name/op/opkg-utils/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchgit,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation {
@@ -15,6 +16,12 @@ stdenv.mkDerivation {
     sha256 = "09jfkq2p5wv0ifxkw62f4m7pkvpaalh74j2skymi8lh4268krfwz";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the shell scripts in bin, such as opkg-build
+  buildInputs = [ bashNonInteractive ];
+
   preBuild = ''
     makeFlagsArray+=(PREFIX="$out")
   '';
