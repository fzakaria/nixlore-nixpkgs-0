From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.shwim: init at 26.2.0
Date: Tue, 16 Dec 2025 09:46:39 +0000
Message-ID: <471307.patch.3f3557079656@nixpkgs.nixlore.dev>
In-Reply-To: <471307@nixpkgs.nixlore.dev>
References: <471307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471307/commits/3f35570796561f31680b81ba6b69dfc862945d26
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shwim/default.nix          | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/python-modules/shwim/default.nix

diff --git a/pkgs/development/python-modules/shwim/default.nix b/pkgs/development/python-modules/shwim/default.nix
new file mode 100644
index 000000000000..a7e66ba5c703
--- /dev/null
+++ b/pkgs/development/python-modules/shwim/default.nix
@@ -0,0 +1,91 @@
+{
+  attrs,
+  buildPythonPackage,
+  click,
+  copyDesktopItems,
+  fetchFromGitHub,
+  fetchurl,
+  fowl,
+  hatchling,
+  lib,
+  magic-wormhole,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  tty-share,
+  twisted,
+}:
+buildPythonPackage rec {
+  pname = "shwim";
+  version = "26.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meejah";
+    repo = "shwim";
+    tag = version;
+    hash = "sha256-+PSqAEd4SjFaMhII8kxrz/uAJSpw2UrElZM1H/BH+gY=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    copyDesktopItems
+  ];
+
+  dependencies = [
+    twisted
+    attrs
+    click
+    fowl
+    magic-wormhole
+  ];
+
+  makeWrapperArgs = [
+    "--suffix PATH : ${lib.makeBinPath [ tty-share ]}"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "shwim";
+      exec = "shwim";
+      icon = "shwim";
+      desktopName = "Shwim";
+      comment = "Share terminal sessions over magic wormhole";
+      categories = [
+        "System"
+        "Utility"
+        "TerminalEmulator"
+      ];
+      terminal = true;
+    })
+  ];
+
+  postInstall = ''
+    # Install icon
+    install -Dm644 ${
+      fetchurl {
+        url = "https://github.com/meejah/shwim/raw/main/media/logo-shell-256.png";
+        hash = "sha256-iOeWPfEHh4Kemb0n7UMQuYqJo4JixABGXtfatyZ+I5I=";
+      }
+    } $out/share/pixmaps/shwim.png
+  '';
+
+  pythonImportsCheck = [ "shwim" ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/shwim --help | grep Usage
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Share terminal sessions over magic wormhole";
+    homepage = "https://github.com/meejah/shwim";
+    license = lib.licenses.mit;
+    mainProgram = "shwim";
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b812525f4ce..a65a0cf6e6f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17551,6 +17551,8 @@ self: super: with self; {
 
   shutilwhich = callPackage ../development/python-modules/shutilwhich { };
 
+  shwim = callPackage ../development/python-modules/shwim { };
+
   sievelib = callPackage ../development/python-modules/sievelib { };
 
   signalslot = callPackage ../development/python-modules/signalslot { };
