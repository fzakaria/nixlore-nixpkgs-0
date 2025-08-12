From: "Daniel Beecham" <daniel@beecham.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyautogui: Run the checkPhase only for Linux
Date: Tue, 12 Aug 2025 12:45:28 +0000
Message-ID: <433084.patch.96370c7e5eb1@nixpkgs.nixlore.dev>
In-Reply-To: <433084@nixpkgs.nixlore.dev>
References: <433084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433084/commits/96370c7e5eb1fbafda548e07dc5237cd92c91ffc
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `xvfb-run` and `scrot` packages only exists for linux, so tests
do not pass on other platforms.
---
 pkgs/development/python-modules/pyautogui/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
index 03cb123a8df3..80a46e190944 100644
--- a/pkgs/development/python-modules/pyautogui/default.nix
+++ b/pkgs/development/python-modules/pyautogui/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   mouseinfo,
@@ -25,6 +26,9 @@ buildPythonPackage {
     hash = "sha256-R9tcTqxUaqw63FLOGFRaO/Oz6kD7V6MPHdQ8A29NdXw=";
   };
 
+  # `xvfb-run` and `scrot` are only available for Linux, not e.g. darwin, and these
+  # checks will only succeed on Linux.
+  doCheck = stdenv.hostPlatform.isLinux;
   nativeCheckInputs = [
     xvfb-run
     scrot
