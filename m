From: "Stanislaw Schlosser" <9035310+exceptionptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tsm-app: init at 1.1.16
Date: Thu, 24 Sep 2026 18:29:25 +0000
Message-ID: <566594.patch.64c3e3db474c@nixpkgs.nixlore.dev>
In-Reply-To: <566594@nixpkgs.nixlore.dev>
References: <566594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566594/commits/64c3e3db474c47bab1264d4ab28b2ff121f7dc2e
X-GitHub-Login: exceptionptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsm-app/package.nix | 116 ++++++++++++++++++++++++++++
 1 file changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/ts/tsm-app/package.nix

diff --git a/pkgs/by-name/ts/tsm-app/package.nix b/pkgs/by-name/ts/tsm-app/package.nix
new file mode 100644
index 000000000000..5f9ff1e31f55
--- /dev/null
+++ b/pkgs/by-name/ts/tsm-app/package.nix
@@ -0,0 +1,116 @@
+# Ready to copy into nixpkgs as pkgs/by-name/ts/tsm-app/package.nix.
+#
+# This differs from flake.nix on purpose: nixpkgs fetches a release tarball
+# rather than building the working tree, and it takes its dependencies as
+# function arguments instead of reaching into an overlay.
+#
+# Before opening the pull request, fill in the hashes:
+#   nix-prefetch-url --unpack \
+#     https://github.com/exceptionptr/tsm-app-linux/archive/refs/tags/v1.1.16.tar.gz
+#
+# APScheduler 4 is still a pre-release, so nixpkgs has 3.x. The app uses the 4.x
+# AsyncScheduler API, so either apscheduler_4 lands in nixpkgs first or this
+# expression keeps the override below.
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  qt6,
+}:
+
+let
+  apscheduler4 = python3Packages.buildPythonPackage rec {
+    pname = "apscheduler";
+    version = "4.0.0a6";
+    pyproject = true;
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      hash = "sha256-UTRhfAKPCX3koJq77vxCYlywzjrctM5J10zCYFQIR2E=";
+    };
+
+    build-system = with python3Packages; [
+      setuptools
+      setuptools-scm
+    ];
+
+    dependencies = with python3Packages; [
+      anyio
+      attrs
+      tenacity
+      tzlocal
+    ];
+
+    doCheck = false; # needs live database and broker services
+    pythonImportsCheck = [ "apscheduler" ];
+  };
+in
+python3Packages.buildPythonApplication rec {
+  pname = "tsm-app";
+  version = "1.1.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "exceptionptr";
+    repo = "tsm-app-linux";
+    tag = "v${version}";
+    hash = "sha256-/CPGY9s1gJpe+eWKioqM0Qp2IigPSp19fTjtxpIcm9I=";
+  };
+
+  # hatch-vcs takes the version from git tags, which a tarball does not carry.
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  build-system = with python3Packages; [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = with python3Packages; [
+    pyside6
+    aiohttp
+    pydantic
+    aiosqlite
+    keyring
+    structlog
+    tomli-w
+    pyyaml
+    typing-extensions
+  ]
+  ++ [ apscheduler4 ];
+
+  # wrapQtAppsHook reads the plugin prefix off qtbase, and fails with
+  # "qtPluginPrefix is unset" when it is not among the build inputs.
+  buildInputs = [ qt6.qtbase ];
+  nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+  dontWrapQtApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  postInstall = ''
+    install -Dm644 packaging/tsm-app.desktop \
+      $out/share/applications/tsm-app.desktop
+    for size in 16 32 48 128 256; do
+      install -Dm644 "tsm/ui/assets/tsm_$size.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/tsm-app.png"
+    done
+  '';
+
+  doCheck = false; # the widget tests need a display stack
+  pythonImportsCheck = [ "tsm" ];
+
+  meta = {
+    description = "TradeSkillMaster auction data downloader for World of Warcraft on Linux";
+    longDescription = ''
+      Signs in to the TradeSkillMaster API, downloads auction house data for
+      your realms, and writes the Lua files the TradeSkillMaster addon reads,
+      for World of Warcraft running under Wine, Lutris, Proton or Steam.
+    '';
+    homepage = "https://github.com/exceptionptr/tsm-app-linux";
+    changelog = "https://github.com/exceptionptr/tsm-app-linux/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "tsm-app";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ exceptionptr ];
+  };
+}
