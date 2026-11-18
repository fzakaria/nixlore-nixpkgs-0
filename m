From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] crusader: fix updateScript to skip CI test tags
Date: Wed, 18 Nov 2026 20:06:50 +0000
Message-ID: <590055.patch.d56d6d215998@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/d56d6d21599880d140db6f4c9e0e0257e69a225f
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has v-ci-test and v-ci-test2 tags next to the vX.Y.Z releases, and nix-update does not treat them as pre-releases, so the bot picked the version "-ci-test2" and the update failed. Only take vX.Y tags with digits. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/cr/crusader/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
index bdfebecd7664..c517a1b4b3ea 100644
--- a/pkgs/by-name/cr/crusader/package.nix
+++ b/pkgs/by-name/cr/crusader/package.nix
@@ -74,7 +74,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^v(\\d+(?:\\.\\d+)*)$" ];
+  };
 
   meta = {
     description = "Network throughput and latency tester";
