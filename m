From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] space-station-14-launcher: add nix-update-script
Date: Sun, 12 Jul 2026 14:31:31 +0000
Message-ID: <541060.patch.9e480764f4de@nixpkgs.nixlore.dev>
In-Reply-To: <541060@nixpkgs.nixlore.dev>
References: <541060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541060/commits/9e480764f4de4a5e2f4521e70094d66fbc6bde03
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-update-script` is needed for releases which change `nugetDeps` to get automatically updated.

(cherry picked from commit d55366fd3768b601dc1b91537019b0e41dc9c3b0)
---
 pkgs/by-name/sp/space-station-14-launcher/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index 09262aa781c7..437fbdf2b704 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   config,
+  nix-update-script,
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
@@ -133,6 +134,8 @@ buildDotnetModule rec {
     icoFileToHiColorTheme SS14.Launcher/Assets/icon.ico ${pname} $out
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Launcher for Space Station 14, a multiplayer game about paranoia and disaster";
     homepage = "https://spacestation14.io";
