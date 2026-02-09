From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] atlauncher: drop postPatch
Date: Mon, 09 Feb 2026 10:41:09 +0000
Message-ID: <488690.patch.6c255b7eb6e2@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/6c255b7eb6e24cf4279a5e9bee6e506d03244ea5
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UI tests were removed from the default set of tests upstream

Ref: https://github.com/ATLauncher/ATLauncher/commit/0cc353e87e57e7cf8f52e20fbe05b22ced8f2633
(cherry picked from commit aefe709b072ad6a8e888744734d4fddf8daca574)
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
