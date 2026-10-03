From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kibot: add update script version regex
Date: Sat, 03 Oct 2026 17:33:36 +0000
Message-ID: <569899.patch.02bd8bc78405@nixpkgs.nixlore.dev>
In-Reply-To: <569899@nixpkgs.nixlore.dev>
References: <569899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569899/commits/02bd8bc784057b16d8fd3dc1f120d7c4ffe53729
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kibot/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ki/kibot/package.nix b/pkgs/by-name/ki/kibot/package.nix
index e4fbc778276b..7b642ff11caa 100644
--- a/pkgs/by-name/ki/kibot/package.nix
+++ b/pkgs/by-name/ki/kibot/package.nix
@@ -5,6 +5,7 @@
   kicad,
   interactive-html-bom-inti-cmnb,
   symlinkJoin,
+  nix-update-script,
 }:
 
 let
@@ -71,6 +72,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     find $out -name '__pycache__' -type d -exec rm -r {} +
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v(\\d.\\d.\\d)" ];
+  };
+
   __structuredAttrs = true;
 
   meta = {
