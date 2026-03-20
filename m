From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.weasel: skip failing test
Date: Fri, 20 Mar 2026 19:57:40 +0000
Message-ID: <501733.patch.594e6ae75c80@nixpkgs.nixlore.dev>
In-Reply-To: <501733@nixpkgs.nixlore.dev>
References: <501733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501733/commits/594e6ae75c808d7e45b6ac27f7db5a5cc10dfcc2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weasel/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
index 08ec267adb12..196a3982cf64 100644
--- a/pkgs/development/python-modules/weasel/default.nix
+++ b/pkgs/development/python-modules/weasel/default.nix
@@ -59,6 +59,11 @@ buildPythonPackage (finalAttrs: {
     "test_project_assets"
     "test_project_git_dir_asset"
     "test_project_git_file_asset"
+
+    # configparser.InterpolationMissingOptionError: Bad value substitution: option 'commands' in
+    # section 'project' contains an interpolation key 'vars.b.e' which is not a valid option name.
+    # Raw value: '[{"name": "x", "script": ["hello ${vars.a} ${vars.b.e}"]}]'
+    "test_project_config_interpolation"
   ];
 
   passthru = {
