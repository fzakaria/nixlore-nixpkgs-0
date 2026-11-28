From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] peakperf: cleanup version check args
Date: Sat, 28 Nov 2026 19:45:07 +0000
Message-ID: <594689.patch.0ac0be64cf41@nixpkgs.nixlore.dev>
In-Reply-To: <594689@nixpkgs.nixlore.dev>
References: <594689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594689/commits/0ac0be64cf415ef70746cb433cb3b1fa323a60a9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pe/peakperf/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pe/peakperf/package.nix b/pkgs/by-name/pe/peakperf/package.nix
index 847f7a22278b..37a9b15aa0be 100644
--- a/pkgs/by-name/pe/peakperf/package.nix
+++ b/pkgs/by-name/pe/peakperf/package.nix
@@ -61,22 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = unstableGitUpdater { };
   };
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  versionCheckProgramArg = [
-    "-v"
-  ];
-
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
   preVersionCheck = ''
     export version=1.18
   '';
 
-  doInstallCheck = true;
-
-  versionCheckProgram = "${placeholder "out"}/bin/peakperf";
-
   meta = {
     homepage = "https://github.com/Dr-Noob/peakperf";
     description = "Achieve peak performance on x86 CPUs and NVIDIA GPUs";
