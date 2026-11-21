From: "Johannes Preiser" <jocraft2010@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] usdb-syncer: add upstream tests
Date: Sat, 21 Nov 2026 17:25:24 +0000
Message-ID: <591384.patch.f0a5c5e3f58a@nixpkgs.nixlore.dev>
In-Reply-To: <591384@nixpkgs.nixlore.dev>
References: <591384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591384/commits/f0a5c5e3f58a23a368039f4759425a993280146a
X-GitHub-Login: JoCraft2010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usdb-syncer/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/us/usdb-syncer/package.nix b/pkgs/by-name/us/usdb-syncer/package.nix
index 7c7d5fa87b8f..1682c04c5e5a 100644
--- a/pkgs/by-name/us/usdb-syncer/package.nix
+++ b/pkgs/by-name/us/usdb-syncer/package.nix
@@ -114,6 +114,26 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "$RCC" -g python "$qrc" -o "$FORMS/resources_rc.py"
   '';
 
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    defusedxml
+  ];
+
+  disabledTestPaths = [
+    # Inspects icon files in the source tree, which the wheel excludes,
+    # so it can't pass against the installed package.
+    "tests/unit/test_icons.py"
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  disabledTests = [
+    # Fetches the remote config from raw.githubusercontent.com, which fails in the sandbox
+    "test_discord_webhook_url"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
