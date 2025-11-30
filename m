From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fittrackee: fix build and tests
Date: Sun, 30 Nov 2025 20:18:26 +0000
Message-ID: <466650.patch.cb2743d2070c@nixpkgs.nixlore.dev>
In-Reply-To: <466650@nixpkgs.nixlore.dev>
References: <466650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466650/commits/cb2743d2070ce0568b72eb0388f7cc50ca580564
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index f285a78a6a35..cb04227827ad 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -22,6 +22,15 @@ python3Packages.buildPythonApplication rec {
     python3Packages.poetry-core
   ];
 
+  # The upstream project changed the behavior of the CLI when --set-admin and --set-role are used together.
+  # Previously, it would raise an error, but now it issues a deprecation warning.
+  # This patch updates the test assertion to expect the new deprecation warning message.
+  # See upstream commit 6eda1b6119b3e41bdf8896e74b4a07d3c9e97609.
+  postPatch = ''
+    substituteInPlace fittrackee/tests/users/test_users_commands.py \
+      --replace '"--set-admin and --set-role can not be used together."' '"WARNING: --set-admin is deprecated. Please use --set-role option instead."'
+  '';
+
   pythonRelaxDeps = [
     "authlib"
     "fitdecode"
@@ -33,6 +42,7 @@ python3Packages.buildPythonApplication rec {
     "pyopenssl"
     "pytz"
     "sqlalchemy"
+    "xmltodict"
   ];
 
   dependencies =
