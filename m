From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-aidot: init at 0.3.53
Date: Sun, 07 Jun 2026 02:52:40 +0000
Message-ID: <529004.patch.dff8c11a7696@nixpkgs.nixlore.dev>
In-Reply-To: <529004@nixpkgs.nixlore.dev>
References: <529004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529004/commits/dff8c11a7696af0f18006e8d61f8004635f23a38
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-aidot/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-aidot/default.nix

diff --git a/pkgs/development/python-modules/python-aidot/default.nix b/pkgs/development/python-modules/python-aidot/default.nix
new file mode 100644
index 000000000000..49932bc68d0e
--- /dev/null
+++ b/pkgs/development/python-modules/python-aidot/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  cryptography,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-aidot";
+  version = "0.3.53";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AiDot-Development-Team";
+    repo = "python-AiDot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wo3eadMg1HxMjoGpiDSUImw36qN3zC5QrIAaEwdvbS8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    cryptography
+    requests
+  ];
+
+  pythonImportsCheck = [ "aidot" ];
+
+  meta = {
+    description = "Control the WiFi lights of AIDOT in the local area network";
+    homepage = "https://github.com/AiDot-Development-Team/python-AiDot";
+    changelog = "https://github.com/AiDot-Development-Team/python-AiDot/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba293e3e670f..331713d50c8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15816,6 +15816,8 @@ self: super: with self; {
 
   pythinkingcleaner = callPackage ../development/python-modules/pythinkingcleaner { };
 
+  python-aidot = callPackage ../development/python-modules/python-aidot { };
+
   python-aodhclient = callPackage ../development/python-modules/python-aodhclient { };
 
   python-apt = callPackage ../development/python-modules/python-apt { };
