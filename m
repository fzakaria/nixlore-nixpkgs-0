From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencascade-occt_7_6: move 404-ing src to github
Date: Fri, 19 Dec 2025 00:18:00 +0000
Message-ID: <472228.patch.3d6720791282@nixpkgs.nixlore.dev>
In-Reply-To: <472228@nixpkgs.nixlore.dev>
References: <472228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472228/commits/3d6720791282cd33b84af820e5d5898747aaa825
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencascade-occt/package.nix |  3 +--
 pkgs/top-level/all-packages.nix              | 12 ++++++------
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 98fbe9913e3d..6a6c5013e4d5 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -22,12 +22,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencascade-occt";
   version = "7.8.1";
-  commit = "V${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
 
   src = fetchFromGitHub {
     owner = "Open-Cascade-SAS";
     repo = "OCCT";
-    tag = finalAttrs.commit;
+    tag = "V${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-tg71cFx9HZ471T/3No9CeEHi8VSo0ZITIuNfTSNB2qU=";
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83f5c07ec7d3..6435a74e165a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7924,14 +7924,14 @@ with pkgs;
 
   openal = openalSoft;
 
-  opencascade-occt_7_6 = opencascade-occt.overrideAttrs rec {
+  opencascade-occt_7_6 = opencascade-occt.overrideAttrs {
     pname = "opencascade-occt";
     version = "7.6.2";
-    commit = "V${builtins.replaceStrings [ "." ] [ "_" ] version}";
-    src = fetchurl {
-      name = "occt-${commit}.tar.gz";
-      url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
-      hash = "sha256-n3KFrN/mN1SVXfuhEUAQ1fJzrCvhiclxfEIouyj9Z18=";
+    src = fetchFromGitHub {
+      owner = "Open-Cascade-SAS";
+      repo = "OCCT";
+      tag = "V7_6_2";
+      hash = "sha256-tg71cFx9HZ471T/3No9CeEHi8VSo0ZITIuNfTSNB2qU=";
     };
     patches = [
       # Backport GCC 14 build fix
