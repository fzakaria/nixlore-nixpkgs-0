From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] iceshelf: 0-unstable-2019-07-03 -> 0-unstable-2025-06-29
Date: Sun, 18 Jan 2026 22:48:03 +0000
Message-ID: <481457.patch.503ad505aa1c@nixpkgs.nixlore.dev>
In-Reply-To: <481457@nixpkgs.nixlore.dev>
References: <481457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481457/commits/503ad505aa1c736ee3f957f0b294e8bf86bd8324
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iceshelf/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ic/iceshelf/package.nix b/pkgs/by-name/ic/iceshelf/package.nix
index 9d60abeb616e..67de9f0768ae 100644
--- a/pkgs/by-name/ic/iceshelf/package.nix
+++ b/pkgs/by-name/ic/iceshelf/package.nix
@@ -3,39 +3,47 @@
   fetchFromGitHub,
   git,
   awscli,
-  python3,
+  python3Packages,
+  unstableGitUpdater,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication {
   pname = "iceshelf";
-  version = "0-unstable-2019-07-03";
-
+  version = "0-unstable-2025-06-29";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "mrworf";
     repo = "iceshelf";
-    rev = "26768dde3fc54fa412e523eb8f8552e866b4853b";
-    sha256 = "08rcbd14vn7312rmk2hyvdzvhibri31c4r5lzdrwb1n1y9q761qm";
+    rev = "5380c49e3f7f3df04b61a494b2d94db2f2c65e25";
+    sha256 = "hiJZX6HG6a9kUr8R7DdkPBcuH3tmVJthWXrPtCaVayU=";
   };
 
   propagatedBuildInputs = [
-    git
     awscli
-    python3.pkgs.python-gnupg
+    git
+  ];
+
+  dependencies = with python3Packages; [
+    python-gnupg
   ];
 
   installPhase = ''
-    mkdir -p $out/bin $out/share/doc/iceshelf $out/${python3.sitePackages}
+    mkdir -p $out/bin $out/share/doc/iceshelf $out/${python3Packages.python.sitePackages}
     cp -v iceshelf iceshelf-restore $out/bin
     cp -v iceshelf.sample.conf $out/share/doc/iceshelf/
-    cp -rv modules $out/${python3.sitePackages}
+    cp -rv modules $out/${python3Packages.python.sitePackages}
   '';
 
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
   meta = {
     description = "Simple tool to allow storage of signed, encrypted, incremental backups using Amazon's Glacier storage";
     license = lib.licenses.lgpl2;
     homepage = "https://github.com/mrworf/iceshelf";
     maintainers = with lib.maintainers; [ mmahut ];
+    mainProgram = "iceshelf";
   };
 }
