From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qnotero: move wrapqtappshook to nativebuildinputs
Date: Wed, 05 Nov 2025 19:56:39 +0000
Message-ID: <458918.patch.5a2951ba3da8@nixpkgs.nixlore.dev>
In-Reply-To: <458918@nixpkgs.nixlore.dev>
References: <458918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458918/commits/5a2951ba3da8a1b912bef5ac7ae7241cdc627468
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Copilot <175728472+Copilot@users.noreply.github.com>
---
 pkgs/by-name/qn/qnotero/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qn/qnotero/package.nix b/pkgs/by-name/qn/qnotero/package.nix
index 752b4f82035f..10397c69b0ad 100644
--- a/pkgs/by-name/qn/qnotero/package.nix
+++ b/pkgs/by-name/qn/qnotero/package.nix
@@ -21,9 +21,12 @@ python3Packages.buildPythonPackage rec {
 
   build-system = [ python3Packages.setuptools ];
 
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+  ];
+
   dependencies = [
     python3Packages.pyqt5
-    libsForQt5.wrapQtAppsHook
   ];
 
   patchPhase = ''
