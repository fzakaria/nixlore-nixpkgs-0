From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] upsies: add 'updateScript'
Date: Sun, 03 Aug 2025 21:04:48 +0000
Message-ID: <430760.patch.5f1e4580972e@nixpkgs.nixlore.dev>
In-Reply-To: <430760@nixpkgs.nixlore.dev>
References: <430760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430760/commits/5f1e4580972e622b40a8a0c1eb566097f94de517
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsies/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/up/upsies/package.nix b/pkgs/by-name/up/upsies/package.nix
index 14345ea5a0da..bcaf5ef11cad 100644
--- a/pkgs/by-name/up/upsies/package.nix
+++ b/pkgs/by-name/up/upsies/package.nix
@@ -4,6 +4,7 @@
   fetchpatch,
   ffmpeg-headless,
   mediainfo,
+  nix-update-script,
   oxipng,
   python3Packages,
 }:
@@ -91,6 +92,10 @@ python3Packages.buildPythonApplication rec {
     (lib.makeBinPath runtimeDeps)
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "a toolkit for collecting, generating, normalizing and sharing video metadata";
     homepage = "https://upsies.readthedocs.io/";
