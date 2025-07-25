From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tg: migrate to by-name
Date: Fri, 25 Jul 2025 18:34:32 +0000
Message-ID: <428415.patch.5601b10229ab@nixpkgs.nixlore.dev>
In-Reply-To: <428415@nixpkgs.nixlore.dev>
References: <428415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428415/commits/5601b10229abb8717e656600778e48c0600bf6be
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/tg/default.nix                   | 51 -------------------
 pkgs/by-name/tg/tg/package.nix                | 47 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/telegram/tg/default.nix
 create mode 100644 pkgs/by-name/tg/tg/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/tg/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tg/default.nix
deleted file mode 100644
index a12db6326f4e..000000000000
--- a/pkgs/applications/networking/instant-messengers/telegram/tg/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  poetry-core,
-  pythonOlder,
-  stdenv,
-  libnotify,
-  mailcap-fix,
-  python-telegram,
-}:
-
-buildPythonApplication rec {
-  pname = "tg";
-  version = "0.22.0";
-  pyproject = true;
-  disabled = pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "paul-nameless";
-    repo = "tg";
-    tag = "v${version}";
-    hash = "sha256-qzqYkksocR86QFmP75ZE93kMSVmdel+OTxPgt9uZHLI=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "poetry-core>=1.0.0,<2.0.0" "poetry-core"
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    # Fix notifications on platforms other than darwin by providing notify-send
-    sed -i 's|^NOTIFY_CMD = .*|NOTIFY_CMD = "${libnotify}/bin/notify-send {title} {message} -i {icon_path}"|' tg/config.py
-  '';
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    mailcap-fix
-    python-telegram
-  ];
-
-  doCheck = false; # No tests
-
-  meta = {
-    description = "Terminal client for telegram";
-    mainProgram = "tg";
-    homepage = "https://github.com/paul-nameless/tg";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ sikmir ];
-  };
-}
diff --git a/pkgs/by-name/tg/tg/package.nix b/pkgs/by-name/tg/tg/package.nix
new file mode 100644
index 000000000000..ad714cd23cd1
--- /dev/null
+++ b/pkgs/by-name/tg/tg/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  stdenv,
+  libnotify,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "tg";
+  version = "0.22.0";
+  pyproject = true;
+  disabled = python3Packages.pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "paul-nameless";
+    repo = "tg";
+    tag = "v${version}";
+    hash = "sha256-qzqYkksocR86QFmP75ZE93kMSVmdel+OTxPgt9uZHLI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry-core>=1.0.0,<2.0.0" "poetry-core"
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    # Fix notifications on platforms other than darwin by providing notify-send
+    sed -i 's|^NOTIFY_CMD = .*|NOTIFY_CMD = "${libnotify}/bin/notify-send {title} {message} -i {icon_path}"|' tg/config.py
+  '';
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    mailcap-fix
+    python-telegram
+  ];
+
+  doCheck = false; # No tests
+
+  meta = {
+    description = "Terminal client for telegram";
+    mainProgram = "tg";
+    homepage = "https://github.com/paul-nameless/tg";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ sikmir ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f3f58c27b75..b0fa514a1450 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13861,8 +13861,6 @@ with pkgs;
         stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_19.stdenv else stdenv;
       };
 
-  tg = python3Packages.callPackage ../applications/networking/instant-messengers/telegram/tg { };
-
   termdown = python3Packages.callPackage ../applications/misc/termdown { };
 
   terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
