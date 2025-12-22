From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] protonvpn-gui: 4.13.0 -> 4.13.1
Date: Mon, 22 Dec 2025 19:28:24 +0000
Message-ID: <473395.patch.6723ba23b1cd@nixpkgs.nixlore.dev>
In-Reply-To: <473395@nixpkgs.nixlore.dev>
References: <473395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473395/commits/6723ba23b1cd217c492e5ec0acecb8d9fe9b9575
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ProtonVPN/proton-vpn-gtk-app/compare/v4.13.0...v4.13.1
---
 pkgs/by-name/pr/protonvpn-gui/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/protonvpn-gui/package.nix b/pkgs/by-name/pr/protonvpn-gui/package.nix
index fc4b54a9cf62..961ae4f48c3d 100644
--- a/pkgs/by-name/pr/protonvpn-gui/package.nix
+++ b/pkgs/by-name/pr/protonvpn-gui/package.nix
@@ -3,23 +3,23 @@
   python3Packages,
   fetchFromGitHub,
   gobject-introspection,
-  wrapGAppsHook3,
-  libnotify,
-  withIndicator ? true,
   libappindicator-gtk3,
   libayatana-appindicator,
+  libnotify,
+  wrapGAppsHook3,
+  withIndicator ? true,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "protonvpn-gui";
-  version = "4.13.0";
+  version = "4.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     tag = "v${version}";
-    hash = "sha256-1T8gh0aKYiVnkr4SLg2a5Hcc8FQn8llofCXxeZGwd8I=";
+    hash = "sha256-pfk7ttQp7nWpGWqBWny9VdSktpB7RoBJIcF/pF6gAfA=";
   };
 
   nativeBuildInputs = [
@@ -72,10 +72,18 @@ python3Packages.buildPythonApplication rec {
   preCheck = ''
     # Needed for Permission denied: '/homeless-shelter'
     export HOME=$(mktemp -d)
+    export XDG_RUNTIME_DIR=$(mktemp -d)
   '';
 
-  # Gets a segmentation fault after the widgets test
-  doCheck = false;
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  disabledTestPaths = [
+    # Segmentation fault during widgets tests
+    "tests/unit/widgets"
+  ];
 
   meta = {
     description = "Proton VPN GTK app for Linux";
