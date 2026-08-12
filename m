From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-coding-agent: Prune development dependencies
Date: Wed, 12 Aug 2026 20:47:54 +0000
Message-ID: <552036.patch.8d3203d7484a@nixpkgs.nixlore.dev>
In-Reply-To: <552036@nixpkgs.nixlore.dev>
References: <552036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552036/commits/8d3203d7484a226b7fcea190e5b2aa810b74232e
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 579d5bc11dab..fbf38203f57d 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -69,6 +69,12 @@ buildNpmPackage (finalAttrs: {
     runHook postBuild
   '';
 
+  dontNpmPrune = true;
+
+  preInstall = ''
+    npm prune --omit=dev --no-save
+  '';
+
   # npm workspace symlinks in the output point into packages/ which
   # doesn't exist there. Replace runtime deps with built content and
   # delete the rest.
