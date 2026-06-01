From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] peaclock: migrate to by-name
Date: Mon, 01 Jun 2026 15:16:32 +0000
Message-ID: <526744.patch.391a5360e8f0@nixpkgs.nixlore.dev>
In-Reply-To: <526744@nixpkgs.nixlore.dev>
References: <526744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526744/commits/391a5360e8f002b28867d7b27458557b481b1a15
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/peaclock/default.nix | 35 ---------------------
 pkgs/by-name/pe/peaclock/package.nix        | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/misc/peaclock/default.nix
 create mode 100644 pkgs/by-name/pe/peaclock/package.nix

diff --git a/pkgs/applications/misc/peaclock/default.nix b/pkgs/applications/misc/peaclock/default.nix
deleted file mode 100644
index ea2594deb2d3..000000000000
--- a/pkgs/applications/misc/peaclock/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  gccStdenv,
-  fetchFromGitHub,
-  cmake,
-  libpthread-stubs,
-  icu,
-}:
-
-gccStdenv.mkDerivation (finalAttrs: {
-  pname = "peaclock";
-  version = "0.4.3";
-
-  src = fetchFromGitHub {
-    owner = "octobanana";
-    repo = "peaclock";
-    tag = finalAttrs.version;
-    hash = "sha256-JkRku5lrieyTAXgkF/B9O3+VQwvu3Xga2+tdSPXbApU=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    libpthread-stubs
-    icu
-  ];
-
-  meta = {
-    description = "Clock, timer, and stopwatch for the terminal";
-    homepage = "https://octobanana.com/software/peaclock";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ djanatyn ];
-    mainProgram = "peaclock";
-  };
-})
diff --git a/pkgs/by-name/pe/peaclock/package.nix b/pkgs/by-name/pe/peaclock/package.nix
new file mode 100644
index 000000000000..ea2594deb2d3
--- /dev/null
+++ b/pkgs/by-name/pe/peaclock/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  gccStdenv,
+  fetchFromGitHub,
+  cmake,
+  libpthread-stubs,
+  icu,
+}:
+
+gccStdenv.mkDerivation (finalAttrs: {
+  pname = "peaclock";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "octobanana";
+    repo = "peaclock";
+    tag = finalAttrs.version;
+    hash = "sha256-JkRku5lrieyTAXgkF/B9O3+VQwvu3Xga2+tdSPXbApU=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    libpthread-stubs
+    icu
+  ];
+
+  meta = {
+    description = "Clock, timer, and stopwatch for the terminal";
+    homepage = "https://octobanana.com/software/peaclock";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ djanatyn ];
+    mainProgram = "peaclock";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a081a95e7e4c..a6d07687951e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9639,8 +9639,6 @@ with pkgs;
       ;
   };
 
-  peaclock = callPackage ../applications/misc/peaclock { };
-
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
   pidginPackages = recurseIntoAttrs (
