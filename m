From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.connect-box3: init at 0.2.1
Date: Sun, 12 Apr 2026 13:24:55 +0000
Message-ID: <509263.patch.f5ac9eb951a9@nixpkgs.nixlore.dev>
In-Reply-To: <509263@nixpkgs.nixlore.dev>
References: <509263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509263/commits/f5ac9eb951a99f0d78e3870a2579dead8eba01b2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interact with a Connect Box 3 modem/router

https://github.com/home-assistant-ecosystem/python-connect-box3
---
 pkgs/by-name/co/connect-box/package.nix       |  5 ++
 .../python-modules/connect-box3/default.nix   | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/co/connect-box/package.nix
 create mode 100644 pkgs/development/python-modules/connect-box3/default.nix

diff --git a/pkgs/by-name/co/connect-box/package.nix b/pkgs/by-name/co/connect-box/package.nix
new file mode 100644
index 000000000000..87769f0d7360
--- /dev/null
+++ b/pkgs/by-name/co/connect-box/package.nix
@@ -0,0 +1,5 @@
+{ python3Packages }:
+
+(python3Packages.toPythonApplication python3Packages.connect-box3).overrideAttrs {
+  __structuredAttrs = true;
+}
diff --git a/pkgs/development/python-modules/connect-box3/default.nix b/pkgs/development/python-modules/connect-box3/default.nix
new file mode 100644
index 000000000000..e9fd4a33a4d5
--- /dev/null
+++ b/pkgs/development/python-modules/connect-box3/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  cyclopts,
+  fetchFromGitHub,
+  hatchling,
+  httpx,
+  mashumaro,
+  pytest-asyncio,
+  pytest-httpx,
+  pytestCheckHook,
+  rich,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "connect-box3";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-ecosystem";
+    repo = "python-connect-box3";
+    tag = finalAttrs.version;
+    hash = "sha256-eLrCMziV/+maLIded1n0248Xb14uVBps/gzTUz8NMMc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    cyclopts
+    httpx
+    mashumaro
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-httpx
+  ];
+
+  pythonImportsCheck = [ "connect_box3" ];
+
+  meta = {
+    description = "Interact with a Connect Box 3 modem/router";
+    homepage = "https://github.com/home-assistant-ecosystem/python-connect-box3";
+    changelog = "https://github.com/home-assistant-ecosystem/python-connect-box3/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "connect-box";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91208e3b4e53..87f315ef871e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3160,6 +3160,8 @@ self: super: with self; {
 
   connect-box = callPackage ../development/python-modules/connect-box { };
 
+  connect-box3 = callPackage ../development/python-modules/connect-box3 { };
+
   connected-components-3d = callPackage ../development/python-modules/connected-components-3d { };
 
   connection-pool = callPackage ../development/python-modules/connection-pool { };
