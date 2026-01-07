From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] syncthingtray-minimal: move to pkgs/by-name
Date: Wed, 07 Jan 2026 11:17:36 +0000
Message-ID: <477706.patch.80221fa7e691@nixpkgs.nixlore.dev>
In-Reply-To: <477706@nixpkgs.nixlore.dev>
References: <477706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477706/commits/80221fa7e691b0514641d4bdde0f7a40ad35e219
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthingtray-minimal/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix                   |  7 -------
 2 files changed, 11 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/sy/syncthingtray-minimal/package.nix

diff --git a/pkgs/by-name/sy/syncthingtray-minimal/package.nix b/pkgs/by-name/sy/syncthingtray-minimal/package.nix
new file mode 100644
index 000000000000..aa743d960127
--- /dev/null
+++ b/pkgs/by-name/sy/syncthingtray-minimal/package.nix
@@ -0,0 +1,11 @@
+{
+  syncthingtray,
+}:
+
+syncthingtray.override {
+  webviewSupport = false;
+  jsSupport = false;
+  kioPluginSupport = false;
+  plasmoidSupport = false;
+  systemdSupport = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ddb40fe1109..d99c3a541996 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11886,13 +11886,6 @@ with pkgs;
     # renamed in KF5 -> KF6
     plasma-framework = kdePackages.libplasma;
   };
-  syncthingtray-minimal = syncthingtray.override {
-    webviewSupport = false;
-    jsSupport = false;
-    kioPluginSupport = false;
-    plasmoidSupport = false;
-    systemdSupport = true;
-  };
 
   synergyWithoutGUI = synergy.override { withGUI = false; };
 
