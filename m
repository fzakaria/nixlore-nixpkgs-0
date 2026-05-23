From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rgx: 0.12.1 -> 0.12.3
Date: Sat, 23 May 2026 14:49:55 +0000
Message-ID: <523388.patch.9c82c065bc74@nixpkgs.nixlore.dev>
In-Reply-To: <523388@nixpkgs.nixlore.dev>
References: <523388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523388/commits/9c82c065bc74d5ed817af9a783525005025b0acc
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brevity1swos/rgx/compare/v0.12.1...v0.12.3

Changelogs:

- https://github.com/brevity1swos/rgx/releases/tag/v0.12.2
- https://github.com/brevity1swos/rgx/releases/tag/v0.12.3
---
 pkgs/by-name/rg/rgx/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
index 9b3732a8f1f8..9a58e8e77a26 100644
--- a/pkgs/by-name/rg/rgx/package.nix
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -8,22 +8,29 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rgx";
-  version = "0.12.1";
+  version = "0.12.3";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "brevity1swos";
     repo = "rgx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-05WEJ3gefPjBHuMXWhr135VtYnbteZapiAtNKwm4wxU=";
+    hash = "sha256-01JnU+vDkEIYrEhl9KUGZx2+p2Xw76qjI9mpGsaTPLA=";
   };
 
-  cargoHash = "sha256-CSGuf2jOjyLBfD0Fv3G01FioiyiXX8Bx/IiCkIBWbsQ=";
+  cargoHash = "sha256-ZjfLh+vYlKP0JLxLvnkB9Qr3aQ/Oki/KvQmjCF7G1Mg=";
 
   buildInputs = [ pcre2 ];
 
   buildFeatures = [ "pcre2-engine" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
 
   meta = {
     homepage = "https://github.com/brevity1swos/rgx";
