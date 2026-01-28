From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pantalaimon: migrate to by-name, disable incompatible test
Date: Wed, 28 Jan 2026 16:01:06 +0000
Message-ID: <484768.patch.fd50bdcda607@nixpkgs.nixlore.dev>
In-Reply-To: <484768@nixpkgs.nixlore.dev>
References: <484768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484768/commits/fd50bdcda607c31ac69bdf564d0d8fec61e5df81
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantalaimon/default.nix                   | 96 ------------------
 pkgs/by-name/pa/pantalaimon/package.nix       | 97 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 97 insertions(+), 98 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
 create mode 100644 pkgs/by-name/pa/pantalaimon/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
deleted file mode 100644
index d4dccd139d94..000000000000
--- a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchFromGitHub,
-  installShellFiles,
-  nixosTests,
-  enableDbusUi ? true,
-  wrapGAppsHook3,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pantalaimon";
-  version = "0.10.6";
-  pyproject = true;
-
-  # pypi tarball miss tests
-  src = fetchFromGitHub {
-    owner = "matrix-org";
-    repo = "pantalaimon";
-    rev = version;
-    hash = "sha256-g+ZWarZnjlSOpD75yf53Upqj1qDlil7pdbfEsMAsjh0=";
-  };
-
-  build-system = [
-    installShellFiles
-  ]
-  ++ (with python3Packages; [
-    setuptools
-  ]);
-
-  pythonRelaxDeps = [
-    "matrix-nio"
-  ];
-
-  dependencies =
-    with python3Packages;
-    [
-      aiohttp
-      attrs
-      cachetools
-      click
-      janus
-      keyring
-      logbook
-      (matrix-nio.override { withOlm = true; })
-      peewee
-      platformdirs
-      prompt-toolkit
-    ]
-    ++ lib.optionals enableDbusUi optional-dependencies.ui;
-
-  optional-dependencies.ui = with python3Packages; [
-    dbus-python
-    notify2
-    pygobject3
-    pydbus
-  ];
-
-  nativeCheckInputs =
-    with python3Packages;
-    [
-      aioresponses
-      faker
-      pytest-aiohttp
-      pytestCheckHook
-    ]
-    ++ lib.concatAttrValues optional-dependencies;
-
-  nativeBuildInputs = lib.optionals enableDbusUi [
-    wrapGAppsHook3
-  ];
-
-  dontWrapGApps = enableDbusUi;
-  makeWrapperArgs = lib.optionals enableDbusUi [
-    "\${gappsWrapperArgs[@]}"
-  ];
-
-  # darwin has difficulty communicating with server, fails some integration tests
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  postInstall = ''
-    installManPage docs/man/*.[1-9]
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) pantalaimon;
-  };
-
-  meta = {
-    description = "End-to-end encryption aware Matrix reverse proxy daemon";
-    homepage = "https://github.com/matrix-org/pantalaimon";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ valodim ];
-  };
-}
diff --git a/pkgs/by-name/pa/pantalaimon/package.nix b/pkgs/by-name/pa/pantalaimon/package.nix
new file mode 100644
index 000000000000..1ebed7bc878a
--- /dev/null
+++ b/pkgs/by-name/pa/pantalaimon/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+  nixosTests,
+  enableDbusUi ? true,
+  wrapGAppsHook3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pantalaimon";
+  version = "0.10.6";
+  pyproject = true;
+
+  # pypi tarball miss tests
+  src = fetchFromGitHub {
+    owner = "matrix-org";
+    repo = "pantalaimon";
+    rev = version;
+    hash = "sha256-g+ZWarZnjlSOpD75yf53Upqj1qDlil7pdbfEsMAsjh0=";
+  };
+
+  build-system = [
+    installShellFiles
+  ]
+  ++ (with python3Packages; [
+    setuptools
+  ]);
+
+  pythonRelaxDeps = [
+    "matrix-nio"
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      aiohttp
+      attrs
+      cachetools
+      click
+      janus
+      keyring
+      logbook
+      (matrix-nio.override { withOlm = true; })
+      peewee
+      platformdirs
+      prompt-toolkit
+    ]
+    ++ lib.optionals enableDbusUi optional-dependencies.ui;
+
+  optional-dependencies.ui = with python3Packages; [
+    dbus-python
+    notify2
+    pygobject3
+    pydbus
+  ];
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      aioresponses
+      faker
+      pytest-aiohttp
+      pytestCheckHook
+    ]
+    ++ lib.concatAttrValues optional-dependencies;
+
+  nativeBuildInputs = lib.optionals enableDbusUi [
+    wrapGAppsHook3
+  ];
+
+  dontWrapGApps = enableDbusUi;
+  makeWrapperArgs = lib.optionals enableDbusUi [
+    "\${gappsWrapperArgs[@]}"
+  ];
+
+  # darwin has difficulty communicating with server, fails some integration tests
+  # Tests are incompatible with pytest>=8 and Python 3.13
+  doCheck = !stdenv.hostPlatform.isDarwin && python3Packages.pythonOlder "3.13";
+
+  postInstall = ''
+    installManPage docs/man/*.[1-9]
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) pantalaimon;
+  };
+
+  meta = {
+    description = "End-to-end encryption aware Matrix reverse proxy daemon";
+    homepage = "https://github.com/matrix-org/pantalaimon";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ valodim ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ea0341af47d..4c95846285c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11072,8 +11072,6 @@ with pkgs;
     };
   };
 
-  pantalaimon = callPackage ../applications/networking/instant-messengers/pantalaimon { };
-
   pantalaimon-headless = callPackage ../applications/networking/instant-messengers/pantalaimon {
     enableDbusUi = false;
   };
