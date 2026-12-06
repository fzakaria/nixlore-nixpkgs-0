From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] gccmakedep: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:55 +0000
Message-ID: <598343.patch.33968af31baf@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/33968af31baf9bb972b441703bc667207526bd62
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gccmakedep/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gc/gccmakedep/package.nix b/pkgs/by-name/gc/gccmakedep/package.nix
index e06c9f3e09f1..460d45e5796d 100644
--- a/pkgs/by-name/gc/gccmakedep/package.nix
+++ b/pkgs/by-name/gc/gccmakedep/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   writeScript,
 }:
 
@@ -14,6 +15,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/7aafNU5/iGdkY1GiL/5Q7nEGpAatSLWIiz6NesNi78=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of gccmakedep
+  buildInputs = [ bashNonInteractive ];
+
   passthru.updateScript = writeScript "update-${finalAttrs.pname}" ''
     #!/usr/bin/env nix-shell
     #!nix-shell -i bash -p common-updater-scripts
