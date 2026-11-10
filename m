From: "Jonas Rabenstein" <17673711+nonapode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.ardundzdf: init at 5.5.6
Date: Tue, 10 Nov 2026 23:07:22 +0000
Message-ID: <586450.patch.e4819ed047af@nixpkgs.nixlore.dev>
In-Reply-To: <586450@nixpkgs.nixlore.dev>
References: <586450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586450/commits/e4819ed047af04eed413e400c5b9255e12bd052f
X-GitHub-Login: nonapode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/ardundzdf/default.nix   | 39 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/ardundzdf/default.nix

diff --git a/pkgs/applications/video/kodi/addons/ardundzdf/default.nix b/pkgs/applications/video/kodi/addons/ardundzdf/default.nix
new file mode 100644
index 000000000000..2a8f2745a37f
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/ardundzdf/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildKodiAddon,
+  fetchFromGitHub,
+  addonUpdateScript,
+  requests,
+  kodi-six,
+}:
+
+buildKodiAddon rec {
+  pname = "ARDundZDF";
+  namespace = "plugin.video.ardundzdf";
+  version = "5.5.6";
+
+  src = fetchFromGitHub {
+    owner = "rols1";
+    repo = "Kodi-Addon-ARDundZDF";
+    rev = version;
+    hash = "sha256-WPjA0HeFFVtoM9xN7zG11hAk6HVv1S2RD7qITFggODE=";
+  };
+
+  propagatedBuildInputs = [
+    kodi-six
+    requests
+  ];
+
+  passthru = {
+    updateScript = addonUpdateScript {
+      attrPath = "kodi.packages.ardundzdf";
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/rols1/Kodi-Addon-ARDundZDF";
+    description = "Kodi add-on for accessing ARD and ZDF media libraries, live TV, radio and podcasts";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.kodi ];
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 3e966b4f6a37..cd046cf0e67b 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -81,6 +81,8 @@ let
 
     arteplussept = callPackage ../applications/video/kodi/addons/arteplussept { };
 
+    ardundzdf = callPackage ../applications/video/kodi/addons/ardundzdf { };
+
     bluetooth-manager = callPackage ../applications/video/kodi/addons/bluetooth-manager { };
 
     controller-topology-project =
