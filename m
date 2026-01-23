From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsh: add pname and version, also move to by-name
Date: Fri, 23 Jan 2026 09:30:23 +0000
Message-ID: <482980.patch.634b10c1d151@nixpkgs.nixlore.dev>
In-Reply-To: <482980@nixpkgs.nixlore.dev>
References: <482980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482980/commits/634b10c1d151ab5620b4ce6f72ec4f4d366c3b21
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsh/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix | 5 -----
 2 files changed, 9 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/bs/bsh/package.nix

diff --git a/pkgs/by-name/bs/bsh/package.nix b/pkgs/by-name/bs/bsh/package.nix
new file mode 100644
index 000000000000..c235d9323340
--- /dev/null
+++ b/pkgs/by-name/bs/bsh/package.nix
@@ -0,0 +1,9 @@
+{ fetchurl }:
+
+fetchurl (finalAttrs: {
+  name = "${finalAttrs.pname}-${finalAttrs.version}.jar";
+  pname = "bsh";
+  version = "2.0b5";
+  url = "http://www.beanshell.org/bsh-${finalAttrs.version}.jar";
+  hash = "sha256-YjIZlWOAc1SzvLWs6z3BNlAvAixrDvdDmHqD9m/uWlw=";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587d9273d9af..acec04ef9adc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1675,11 +1675,6 @@ with pkgs;
 
   bozohttpd-minimal = bozohttpd.override { minimal = true; };
 
-  bsh = fetchurl {
-    url = "http://www.beanshell.org/bsh-2.0b5.jar";
-    hash = "sha256-YjIZlWOAc1SzvLWs6z3BNlAvAixrDvdDmHqD9m/uWlw=";
-  };
-
   cabal2nix-unwrapped = haskell.lib.compose.justStaticExecutables (
     haskellPackages.generateOptparseApplicativeCompletions [ "cabal2nix" ] haskellPackages.cabal2nix
   );
