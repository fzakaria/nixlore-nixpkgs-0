From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beetsPackages.yearfixer: init at 0.0.5
Date: Wed, 23 Jul 2025 17:11:57 +0000
Message-ID: <427808.patch.721b24413374@nixpkgs.nixlore.dev>
In-Reply-To: <427808@nixpkgs.nixlore.dev>
References: <427808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427808/commits/721b24413374ee5afe8a527f21ab0887a4afcae7
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix           |  1 +
 pkgs/tools/audio/beets/plugins/yearfixer.nix | 50 ++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/tools/audio/beets/plugins/yearfixer.nix

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index d13ce2d71c5c..2162c58f3a10 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -57,6 +57,7 @@ lib.makeExtensible (
     audible = callPackage ./plugins/audible.nix { beets = self.beets-minimal; };
     copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
     filetote = callPackage ./plugins/filetote.nix { beets = self.beets-minimal; };
+    yearfixer = callPackage ./plugins/yearfixer.nix { beets = self.beets-minimal; };
   }
   // lib.optionalAttrs config.allowAliases {
     extrafiles = throw "extrafiles is unmaintained since 2020 and broken since beets 2.0.0";
diff --git a/pkgs/tools/audio/beets/plugins/yearfixer.nix b/pkgs/tools/audio/beets/plugins/yearfixer.nix
new file mode 100644
index 000000000000..09bf047e169a
--- /dev/null
+++ b/pkgs/tools/audio/beets/plugins/yearfixer.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  beets,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "beets-yearfixer";
+  version = "0.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adamjakab";
+    repo = "BeetsPluginYearFixer";
+    tag = "v${version}";
+    hash = "sha256-TDRkCihp+hB33e9LCBpUye+KobpTPrDMutMa4zHJQ68=";
+  };
+
+  nativeBuildInputs = [
+    beets
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ]
+  ++ (with python3Packages; [
+    pytestCheckHook
+    six
+  ]);
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Beets plugin for obsessive-compulsive music geeks to fix missing album release date";
+    homepage = "https://github.com/adamjakab/BeetsPluginYearFixer";
+    maintainers = with lib.maintainers; [ bandithedoge ];
+    license = lib.licenses.mit;
+    inherit (beets.meta) platforms;
+  };
+}
