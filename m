From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plausible: refactor with lib use in meta
Date: Wed, 16 Jul 2025 11:34:23 +0000
Message-ID: <425757.patch.58e620e91a95@nixpkgs.nixlore.dev>
In-Reply-To: <425757@nixpkgs.nixlore.dev>
References: <425757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425757/commits/58e620e91a956c33c91639ad13ab54998a7176cb
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plausible/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pl/plausible/package.nix b/pkgs/by-name/pl/plausible/package.nix
index 3b4a01bfabc3..e3a854e51196 100644
--- a/pkgs/by-name/pl/plausible/package.nix
+++ b/pkgs/by-name/pl/plausible/package.nix
@@ -174,13 +174,13 @@ beamPackages.mixRelease rec {
     mix do deps.loadpaths --no-deps-check, phx.digest priv/static
   '';
 
-  meta = with lib; {
-    license = licenses.agpl3Plus;
+  meta = {
+    license = lib.licenses.agpl3Plus;
     homepage = "https://plausible.io/";
     changelog = "https://github.com/plausible/analytics/blob/${src.rev}/CHANGELOG.md";
     description = "Simple, open-source, lightweight (< 1 KB) and privacy-friendly web analytics alternative to Google Analytics";
     mainProgram = "plausible";
-    teams = [ teams.cyberus ];
-    platforms = platforms.unix;
+    teams = with lib.teams; [ cyberus ];
+    platforms = lib.platforms.unix;
   };
 }
