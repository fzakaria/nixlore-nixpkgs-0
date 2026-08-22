From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuradioPackages.fosphor: fix version, modernize
Date: Sat, 22 Aug 2026 23:57:46 +0000
Message-ID: <555550.patch.1c19a5c13d6e@nixpkgs.nixlore.dev>
In-Reply-To: <555550@nixpkgs.nixlore.dev>
References: <555550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555550/commits/1c19a5c13d6e36d09a763b22c2511f7c9c5feb6b
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnuradio-modules/fosphor/default.nix        | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/gnuradio-modules/fosphor/default.nix b/pkgs/development/gnuradio-modules/fosphor/default.nix
index 34fba81b1341..13416608d4a1 100644
--- a/pkgs/development/gnuradio-modules/fosphor/default.nix
+++ b/pkgs/development/gnuradio-modules/fosphor/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   mkDerivation,
-  fetchgit,
+  fetchFromGitea,
   gnuradio,
   cmake,
   pkg-config,
@@ -26,13 +26,18 @@
 
 mkDerivation {
   pname = "gr-fosphor";
-  version = "unstable-2024-03-23";
+  version = "0-unstable-2024-03-23";
 
-  # It is a gitea instance, but its archive service doesn't work very well so
-  # we can't use it.
-  src = fetchgit {
-    url = "https://gitea.osmocom.org/sdr/gr-fosphor.git";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "gitea.osmocom.org";
+    owner = "sdr";
+    repo = "gr-fosphor";
     rev = "74d54fc0b3ec9aeb7033686526c5e766f36eaf24";
+    # the host doesn't serve tarballs
+    forceFetchGit = true;
     hash = "sha256-FBmH4DmKATl0FPFU7T30OrYYmxlSTTLm1SZpt0o1qkw=";
   };
   disabled = gnuradioOlder "3.9" || gnuradioAtLeast "3.11";
