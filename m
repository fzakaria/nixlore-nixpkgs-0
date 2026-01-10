From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stirling-pdf: disable automatic updates
Date: Sat, 10 Jan 2026 16:24:28 +0000
Message-ID: <478764.patch.5bc8066ec695@nixpkgs.nixlore.dev>
In-Reply-To: <478764@nixpkgs.nixlore.dev>
References: <478764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478764/commits/5bc8066ec695ab567c933d57083963ed1d18d70c
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2.0 the frontend is built using an NPM build that's wrapped into
the Gradle build. This requires additional work to make everything work
inside Nix' build sandbox.

Context: https://github.com/NixOS/nixpkgs/pull/465183#pullrequestreview-3647028893
---
 pkgs/by-name/st/stirling-pdf/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index a3a121615aab..318289839256 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -59,7 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  # See https://github.com/NixOS/nixpkgs/pull/465183#pullrequestreview-3647028893
+  # passthru.updateScript = ./update.sh;
 
   meta = {
     changelog = "https://github.com/Stirling-Tools/Stirling-PDF/releases/tag/v${finalAttrs.version}";
