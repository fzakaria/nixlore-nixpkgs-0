From: "Gabriel Santos" <gabrielsantosdesouza@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _4get: init at 0-unstable-2026-10-10
Date: Sun, 11 Oct 2026 17:51:15 +0000
Message-ID: <572902.patch.9988b0e95967@nixpkgs.nixlore.dev>
In-Reply-To: <572902@nixpkgs.nixlore.dev>
References: <572902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572902/commits/9988b0e9596731e708d874e735fff1032c60eeb1
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/_4/_4get/package.nix | 61 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/_4/_4get/package.nix

diff --git a/pkgs/by-name/_4/_4get/package.nix b/pkgs/by-name/_4/_4get/package.nix
new file mode 100644
index 000000000000..2817351582b0
--- /dev/null
+++ b/pkgs/by-name/_4/_4get/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitea,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "4get";
+  version = "0-unstable-2026-10-10";
+
+  src = fetchFromGitea {
+    domain = "git.lolcat.ca";
+    owner = "lolcat";
+    repo = "4get";
+    rev = "836521b8d741ed22070310a2bf9218dde1daaec8";
+    hash = "sha256-wqO2qxK9iQ3tV3luyPkmlCluCYQMW30/G9dUY+KaxXY=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontBuild = true;
+
+  postPatch = ''
+        # Allow overriding configuration via FOURGET_CONFIG env var or /etc/4get/config.php
+        mv data/config.php data/config.default.php
+        substituteInPlace data/config.default.php \
+          --replace-fail '<?php' '<?php if (!class_exists("default_config")) {' \
+          --replace-fail 'class config{' 'class default_config{'
+        echo "}" >> data/config.default.php
+
+        cat << 'EOF' > data/config.php
+    <?php
+    require_once __DIR__ . "/config.default.php";
+
+    if (($configFile = getenv('FOURGET_CONFIG')) && file_exists($configFile)) {
+        require_once $configFile;
+    } elseif (file_exists('/etc/4get/config.php')) {
+        require_once '/etc/4get/config.php';
+    } else {
+        class config extends default_config {}
+    }
+    EOF
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp -r * "$out/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Privacy-respecting proxy search engine";
+    homepage = "https://git.lolcat.ca/lolcat/4get";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ gs-101 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0af80f741252..3151e74024cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10720,4 +10720,6 @@ with pkgs;
   };
 
   feishin-web = feishin.override { webVersion = true; };
+
+  fourget = _4get;
 }
