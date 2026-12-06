From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dev86: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:15:49 +0000
Message-ID: <598344.patch.318f1ce99ed1@nixpkgs.nixlore.dev>
In-Reply-To: <598344@nixpkgs.nixlore.dev>
References: <598344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598344/commits/318f1ce99ed19babd8a35968963703ca2f4f6ba1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dev86/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/de/dev86/package.nix b/pkgs/by-name/de/dev86/package.nix
index a5518e15275a..7c6765513f55 100644
--- a/pkgs/by-name/de/dev86/package.nix
+++ b/pkgs/by-name/de/dev86/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-nY5awJzEO+xbJRAbeRJgKjJf30SNz2Bg346KMNDtmls=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of as86_encap
+  buildInputs = [ bashNonInteractive ];
+
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   meta = {
