From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antora: 3.1.15 -> 3.2.3
Date: Thu, 10 Dec 2026 13:02:38 +0000
Message-ID: <600340.patch.81e8efd6b344@nixpkgs.nixlore.dev>
In-Reply-To: <600340@nixpkgs.nixlore.dev>
References: <600340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600340/commits/81e8efd6b3440da0d41ff003e6bd53b864e666bd
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://nixpkgs-update-logs.nixos.org/antora/2026-12-05.log

Changelog: https://gitlab.com/antora/antora/-/blob/v3.2.3/CHANGELOG.adoc
Diff: https://gitlab.com/antora/antora/-/compare/v3.1.15...v3.2.3

Assisted-by: Crush (gemini-4-neon)
---
 pkgs/by-name/an/antora/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/an/antora/package.nix b/pkgs/by-name/an/antora/package.nix
index a62917a491be..df3519e0c2fb 100644
--- a/pkgs/by-name/an/antora/package.nix
+++ b/pkgs/by-name/an/antora/package.nix
@@ -8,25 +8,19 @@
 
 buildNpmPackage rec {
   pname = "antora";
-  version = "3.1.15";
+  version = "3.2.3";
 
   src = fetchFromGitLab {
     owner = "antora";
     repo = "antora";
     tag = "v${version}";
-    hash = "sha256-Ok9KuDiyKEY8ggo1TnlME91zj4zvv4CWR1hldDheVgs=";
+    hash = "sha256-so21YbjAKf6YCY4fIlnRiNLU7QUUm07JLimdm50Pwqo=";
   };
 
-  npmDepsHash = "sha256-AuYEi2T+yLtJyJIJIzTol+cs+9Terqe3bQalVnq2XR4=";
+  npmDepsHash = "sha256-LofVkET6NDBWL3vjTeUrd+xdAVtV8gpj4/JjajvVfrs=";
 
-  # This is to stop tests from being ran, as some of them fail due to trying to query remote repositories
-  # Also disable the postbuild lint step which tries to download @biomejs/biome at build time
-  postPatch = ''
-    substituteInPlace package.json --replace-warn \
-      '"_mocha"' '""'
-    substituteInPlace package.json --replace-warn \
-      '"npm run lint"' '""'
-  '';
+  # Upstream `build` only runs network-dependent tests and linting
+  dontNpmBuild = true;
 
   postInstall = ''
     mkdir -p $out/bin
