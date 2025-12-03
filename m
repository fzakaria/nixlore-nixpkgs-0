From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-unpinner: init at 0-unstable-2025-10-30
Date: Wed, 03 Dec 2025 15:06:56 +0000
Message-ID: <467508.patch.c220ff480dfa@nixpkgs.nixlore.dev>
In-Reply-To: <467508@nixpkgs.nixlore.dev>
References: <467508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467508/commits/c220ff480dfaccda2ce53970d3cfe2daabab0167
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-unpinner/package.nix | 62 ++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/an/android-unpinner/package.nix

diff --git a/pkgs/by-name/an/android-unpinner/package.nix b/pkgs/by-name/an/android-unpinner/package.nix
new file mode 100644
index 000000000000..73344ec22bb5
--- /dev/null
+++ b/pkgs/by-name/an/android-unpinner/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  autoPatchelfHook,
+  android-tools,
+  androidenv,
+  frida-tools,
+  libfrida-core,
+  aapt,
+  apksigner,
+}:
+let
+  inherit (python3Packages) buildPythonApplication hatchling rich-click;
+  buildToolsVersion = "33.0.2";
+  androidComposition = androidenv.composeAndroidPackages {
+    buildToolsVersions = [ buildToolsVersion ];
+  };
+in
+buildPythonApplication {
+  pname = "android-unpinner";
+  version = "0-unstable-2025-10-30";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mitmproxy";
+    repo = "android-unpinner";
+    rev = "60cbfee4d43cedaff622d72c27d87e418a111413";
+    sha256 = "sha256-nEkGn7RCraZuRSKp9hsVcRgE1EW6nRqEzxsGXprEd9Q=";
+  };
+
+  build-system = [ hatchling ];
+
+  preBuild = ''
+    ln -sf ${lib.getExe apksigner} android_unpinner/vendor/build_tools/linux/apksigner
+    ln -sf ${lib.getExe' aapt "aapt2"} android_unpinner/vendor/build_tools/linux/aapt2
+    ln -sf ${androidComposition.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersion}/zipalign android_unpinner/vendor/build_tools/linux/zipalign
+    ln -sf ${lib.getExe' android-tools "adb"} android_unpinner/vendor/platform_tools/linux/adb
+  '';
+
+  dependencies = [
+    rich-click
+
+    # https://github.com/mitmproxy/android-unpinner/tree/main/android_unpinner/vendor
+    frida-tools
+    libfrida-core
+    #androidenv.androidPkgs.ndk-bundle
+  ];
+
+  # https://github.com/NixOS/nixpkgs/pull/442819
+  pythonRelaxDeps = [ "rich-click" ];
+
+  pythonImportsCheck = [ "android_unpinner" ];
+
+  meta = {
+    description = "Remove Certificate Pinning from APKs";
+    homepage = "https://github.com/mitmproxy/android-unpinner";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+}
