From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.libloot: init at 0.29.6
Date: Thu, 30 Jul 2026 04:12:25 +0000
Message-ID: <547296.patch.6c4747ca195d@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296/commits/6c4747ca195d83910dc2f13d197e69d4a71e91b7
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: TomaSajt <62384384+TomaSajt@users.noreply.github.com>
Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
---
 .../python-modules/libloot/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/libloot/default.nix

diff --git a/pkgs/development/python-modules/libloot/default.nix b/pkgs/development/python-modules/libloot/default.nix
new file mode 100644
index 000000000000..b7c23e011c02
--- /dev/null
+++ b/pkgs/development/python-modules/libloot/default.nix
@@ -0,0 +1,33 @@
+{
+  buildPythonPackage,
+  lib,
+  libloot-native,
+  rustPlatform,
+}:
+
+buildPythonPackage {
+  inherit (libloot-native) version src cargoDeps; # nixpkgs-update: no auto update
+  pname = "libloot";
+  pyproject = true;
+
+  buildAndTestSubdir = "python";
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "loot" ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    inherit (libloot-native.meta) license platforms;
+    description = "Experimental Python wrapper around libloot";
+    homepage = "https://github.com/loot/libloot/tree/master/python";
+    maintainers = libloot-native.meta.maintainers ++ (with lib.maintainers; [ RoGreat ]);
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33adaf0a472f..c852857ed0ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9718,6 +9718,10 @@ self: super: with self; {
 
   liblistenbrainz = callPackage ../development/python-modules/liblistenbrainz { };
 
+  libloot = callPackage ../development/python-modules/libloot {
+    libloot-native = pkgs.libloot;
+  };
+
   liblp = callPackage ../development/python-modules/liblp { };
 
   liblzfse = callPackage ../development/python-modules/liblzfse { inherit (pkgs) lzfse; };
