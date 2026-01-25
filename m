From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atlauncher: drop postPatch
Date: Sun, 25 Jan 2026 07:34:18 +0000
Message-ID: <483573.patch.aefe709b072a@nixpkgs.nixlore.dev>
In-Reply-To: <483573@nixpkgs.nixlore.dev>
References: <483573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483573/commits/aefe709b072ad6a8e888744734d4fddf8daca574
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UI tests were removed from the default set of tests upstream

Ref: https://github.com/ATLauncher/ATLauncher/commit/0cc353e87e57e7cf8f52e20fbe05b22ced8f2633
---
 pkgs/by-name/at/atlauncher/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 2ec41ca791d2..068bce7b792c 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -33,11 +33,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-x8ch8BdUckweuwEvsOxYG2M5UmbW4fRjF/jJ6feIjIA=";
   };
 
-  postPatch = ''
-    # exclude UI tests
-    sed -i "/test {/a\    exclude '**/BasicLauncherUiTest.class'" build.gradle
-  '';
-
   nativeBuildInputs = [
     gradle
     makeWrapper
