From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] pmccabe: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:46 +0000
Message-ID: <600698.patch.135db6abfea0@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/135db6abfea02ae5d6913c23f066089f51752450
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmccabe/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pm/pmccabe/package.nix b/pkgs/by-name/pm/pmccabe/package.nix
index 2175fe298ea0..069d4fca7aae 100644
--- a/pkgs/by-name/pm/pmccabe/package.nix
+++ b/pkgs/by-name/pm/pmccabe/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0a3h1b9fb87c82d5fbql5lc4gp338pa5s9i66dhw7zk8jdygx474";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of bin/codechanges and bin/vifn
+  buildInputs = [ bashNonInteractive ];
+
   patches = [ ./getopt_on_darwin.patch ];
 
   # GCC 14 made implicit function declarations an error. With this switch we turn them
