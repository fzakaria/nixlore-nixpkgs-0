From: "Quoc Anh Nguyen" <nguyen@qa.id.vn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikey: init at 1.0.31
Date: Wed, 04 Nov 2026 16:57:59 +0000
Message-ID: <583233.patch.b4a4b202eaa7@nixpkgs.nixlore.dev>
In-Reply-To: <583233@nixpkgs.nixlore.dev>
References: <583233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583233/commits/b4a4b202eaa7b5c38a4e15a4d1c305dfaff8313e
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vikey/package.nix | 110 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |   2 +
 2 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/vi/vikey/package.nix

diff --git a/pkgs/by-name/vi/vikey/package.nix b/pkgs/by-name/vi/vikey/package.nix
new file mode 100644
index 000000000000..3ed96e77b57b
--- /dev/null
+++ b/pkgs/by-name/vi/vikey/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  fontconfig,
+  gst_all_1,
+  gtk4,
+  ibus,
+  libadwaita,
+  libnotify,
+  libx11,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  python3,
+  wrapGAppsHook4,
+  xdg-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vikey";
+  version = "1.0.31";
+
+  src = fetchFromGitHub {
+    owner = "tonyminibot";
+    repo = "Vikey";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+LkfC6vjLxmFV7mx1duuiGpWk9by4DT3bPECLvFw/UE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # The daily check only points at the .deb/.rpm downloads on vikey.app, so turn it off by default.
+  # Checking manually from the menu and enabling the switch in the settings both keep working.
+  postPatch = ''
+    substituteInPlace Linux/ibus/Engine.cpp \
+      --replace-fail 'prefs::getInt("AutoUpdate", 1)' 'prefs::getInt("AutoUpdate", 0)'
+    substituteInPlace Linux/settings/Settings.cpp \
+      --replace-fail '"AutoUpdate", 1)' '"AutoUpdate", 0)'
+  '';
+
+  # Not `sourceRoot`: the build reads the whole tree and writes the test tools next to their sources.
+  cmakeDir = "../Linux";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    fontconfig
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gstreamer
+    gtk4
+    ibus
+    libadwaita
+    libx11
+  ];
+
+  nativeCheckInputs = [ python3 ];
+
+  doCheck = true;
+
+  # The deterministic part of Linux/check.sh, without its performance budgets.
+  checkPhase = ''
+    runHook preCheck
+
+    pushd ../Tools/autoswitch
+    export PYTHONUTF8=1
+    python3 rules/run_rules.py
+    python3 rules/golden.py check
+    driver/undo_test
+    popd
+
+    runHook postCheck
+  '';
+
+  # The engine and the settings app run these by name: vikey-settings, curl, notify-send and xdg-open.
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          (placeholder "out")
+          curl
+          libnotify
+          xdg-utils
+        ]
+      }
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vietnamese Telex input method for IBus with automatic language switching";
+    homepage = "https://vikey.app";
+    changelog = "https://github.com/tonyminibot/Vikey/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "vikey-settings";
+    maintainers = with lib.maintainers; [ imcvampire ];
+    platforms = lib.platforms.linux;
+    isIbusEngine = true;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd95ac19d8d8..963143659b8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1745,6 +1745,8 @@ with pkgs;
     typing-booster = callPackage ../tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix {
       typing-booster = ibus-engines.typing-booster-unwrapped;
     };
+
+    inherit vikey;
   };
 
   interception-tools = callPackage ../tools/inputmethods/interception-tools { };
