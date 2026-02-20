From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] utterly-nord-plasma: avoid .dev outputs propagation
Date: Fri, 20 Feb 2026 02:20:44 +0000
Message-ID: <492336.patch.aef93624f949@nixpkgs.nixlore.dev>
In-Reply-To: <492336@nixpkgs.nixlore.dev>
References: <492336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492336/commits/aef93624f94983b51b3b9d12a3421300174d0818
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utterly-nord-plasma/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ut/utterly-nord-plasma/package.nix b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
index 6e27725a1c30..7a1755fe99fe 100644
--- a/pkgs/by-name/ut/utterly-nord-plasma/package.nix
+++ b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
@@ -16,12 +16,15 @@ stdenv.mkDerivation {
     hash = "sha256-moLgBFR+BgoiEBzV3y/LA6JZfLHrG1weL1+h8LN9ztA=";
   };
 
-  propagatedUserEnvPkgs = with kdePackages; [
-    breeze-icons
-    kdeclarative
+  dontWrapQtApps = true;
+
+  propagatedBuildInputs = with kdePackages; [
+    # avoid .dev outputs propagation
+    qt5compat.out
     kirigami
-    libplasma
-    plasma-workspace
+    libplasma.out
+    plasma5support.out
+    plasma-workspace.out
   ];
 
   installPhase = ''
