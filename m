From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnmixer: remove unused pcre dependency
Date: Mon, 22 Jun 2026 04:44:38 +0000
Message-ID: <534134.patch.70849de9e76b@nixpkgs.nixlore.dev>
In-Reply-To: <534134@nixpkgs.nixlore.dev>
References: <534134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534134/commits/70849de9e76bd0dc594ecad8e2f6145f2298c4d3
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnmixer/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pn/pnmixer/package.nix b/pkgs/by-name/pn/pnmixer/package.nix
index a8046dc4f78e..4840b0f5f6f0 100644
--- a/pkgs/by-name/pn/pnmixer/package.nix
+++ b/pkgs/by-name/pn/pnmixer/package.nix
@@ -10,13 +10,16 @@
   glib,
   libnotify,
   libx11,
-  pcre,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pnmixer";
   version = "0.7.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
   src = fetchFromGitHub {
     owner = "nicklan";
     repo = "pnmixer";
@@ -41,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libnotify
     libx11
-    pcre
   ];
 
   meta = {
