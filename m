From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amule,amule-daemon,amule-gui,amule-web: refactor
Date: Wed, 19 Nov 2025 15:58:40 +0000
Message-ID: <463221.patch.7369cf2c2000@nixpkgs.nixlore.dev>
In-Reply-To: <463221@nixpkgs.nixlore.dev>
References: <463221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463221/commits/7369cf2c200085dfe8959e6064ba5a77779d5d30
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Refactor amule package to use finalAttrs pattern
- Update hash format from sha256 to modern hash attribute
- Move amule variants (amule-daemon, amule-gui, amule-web) to pkgs/by-name structure
- Remove variant definitions from all-packages.nix in favor of pkgs/by-name
---
 pkgs/by-name/am/amule-daemon/package.nix |  8 ++++++++
 pkgs/by-name/am/amule-gui/package.nix    |  8 ++++++++
 pkgs/by-name/am/amule-web/package.nix    |  8 ++++++++
 pkgs/by-name/am/amule/package.nix        |  2 +-
 pkgs/top-level/all-packages.nix          | 18 ------------------
 5 files changed, 25 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/am/amule-daemon/package.nix
 create mode 100644 pkgs/by-name/am/amule-gui/package.nix
 create mode 100644 pkgs/by-name/am/amule-web/package.nix

diff --git a/pkgs/by-name/am/amule-daemon/package.nix b/pkgs/by-name/am/amule-daemon/package.nix
new file mode 100644
index 000000000000..9b315af4d446
--- /dev/null
+++ b/pkgs/by-name/am/amule-daemon/package.nix
@@ -0,0 +1,8 @@
+{
+  amule,
+}:
+
+amule.override {
+  monolithic = false;
+  enableDaemon = true;
+}
diff --git a/pkgs/by-name/am/amule-gui/package.nix b/pkgs/by-name/am/amule-gui/package.nix
new file mode 100644
index 000000000000..f3a70460ca94
--- /dev/null
+++ b/pkgs/by-name/am/amule-gui/package.nix
@@ -0,0 +1,8 @@
+{
+  amule,
+}:
+
+amule.override {
+  monolithic = false;
+  client = true;
+}
diff --git a/pkgs/by-name/am/amule-web/package.nix b/pkgs/by-name/am/amule-web/package.nix
new file mode 100644
index 000000000000..2e664cc198ba
--- /dev/null
+++ b/pkgs/by-name/am/amule-web/package.nix
@@ -0,0 +1,8 @@
+{
+  amule,
+}:
+
+amule.override {
+  monolithic = false;
+  httpServer = true;
+}
diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
index 92704f390d0b..f2574e5b9b8f 100644
--- a/pkgs/by-name/am/amule/package.nix
+++ b/pkgs/by-name/am/amule/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amule-project";
     repo = "amule";
     tag = finalAttrs.version;
-    sha256 = "1nm4vxgmisn1b6l3drmz0q04x067j2i8lw5rnf0acaapwlp8qwvi";
+    hash = "sha256-cXOMLuVXKaaAs7lwiqKQx4BOAAa/5jaoWcHqWF/fpNo=";
   };
 
   patches = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a786b2e13f0..01d596765552 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1404,24 +1404,6 @@ with pkgs;
 
   crystfel-headless = callPackage ../applications/science/physics/crystfel { withGui = false; };
 
-  amule-daemon = amule.override {
-    monolithic = false;
-    enableDaemon = true;
-    mainProgram = "amuled";
-  };
-
-  amule-gui = amule.override {
-    monolithic = false;
-    client = true;
-    mainProgram = "amulegui";
-  };
-
-  amule-web = amule.override {
-    monolithic = false;
-    httpServer = true;
-    mainProgram = "amuleweb";
-  };
-
   inherit (callPackages ../tools/security/bitwarden-directory-connector { })
     bitwarden-directory-connector-cli
     bitwarden-directory-connector
