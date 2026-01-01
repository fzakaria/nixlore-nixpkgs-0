From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glasgow: 0-unstable-2025-07-28 -> 0-unstable-2025-12-22
Date: Thu, 01 Jan 2026 17:58:25 +0000
Message-ID: <475973.patch.339b4885c2a1@nixpkgs.nixlore.dev>
In-Reply-To: <475973@nixpkgs.nixlore.dev>
References: <475973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475973/commits/339b4885c2a1fb716ad297b1a2b7b2ebea8f501b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cd25dcd384964d2522ebfb938c0345984cbd6b5)
---
 pkgs/by-name/gl/glasgow/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix
index 56133af24a68..8be3f8f4f861 100644
--- a/pkgs/by-name/gl/glasgow/package.nix
+++ b/pkgs/by-name/gl/glasgow/package.nix
@@ -10,7 +10,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "glasgow";
-  version = "0-unstable-2025-07-28";
+  version = "0-unstable-2025-12-22";
   # Similar to `pdm show`, but without the commit counter
   pdmVersion =
     let
@@ -18,16 +18,17 @@ python3.pkgs.buildPythonApplication rec {
       rev = lib.substring 0 7 src.rev;
     in
     "${tag}.1.dev0+g${rev}";
-  # the latest commit ID touching the `firmware` directory, can differ from rev!
-  firmwareGitRev = "4fe35360";
+  # The latest commit ID touching the `firmware` directory, before a "deploy firmware" commit.
+  # Differs from rev!
+  firmwareGitRev = "8b5afc70";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GlasgowEmbedded";
     repo = "glasgow";
-    rev = "18442e9684cdda4bb2cbd2be9c31b3c6dffc625a";
-    hash = "sha256-b0kpgCHMk5Ylj4hY29sHRzY/zI1JXReHioHxHSO4h5E=";
+    rev = "ccee116d8b59f25ed0874d152f6b9f9974b185f1";
+    hash = "sha256-2fF0lPfRtpci76q4fEhWAwLBXP0kfIP3dH5z8u/+yd8=";
   };
 
   nativeBuildInputs = [
