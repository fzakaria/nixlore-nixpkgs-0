From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.samsung-exlink: init at 1.1.1
Date: Sat, 05 Sep 2026 05:25:37 +0000
Message-ID: <560115.patch.4935a9a1c7a3@nixpkgs.nixlore.dev>
In-Reply-To: <560115@nixpkgs.nixlore.dev>
References: <560115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560115/commits/4935a9a1c7a3720c959392a7f5a7da94176a71b5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/samsung-exlink/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/samsung-exlink/default.nix

diff --git a/pkgs/development/python-modules/samsung-exlink/default.nix b/pkgs/development/python-modules/samsung-exlink/default.nix
new file mode 100644
index 000000000000..fe77b6385127
--- /dev/null
+++ b/pkgs/development/python-modules/samsung-exlink/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+  serialx,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "samsung-exlink";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "samsung-exlink";
+    tag = finalAttrs.version;
+    hash = "sha256-JnuHinva05/nG93qNYojIe6c/UkjrN2y16Cwi1BnQQM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.4,<0.9.0" "uv_build"
+  '';
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ uv-build ];
+
+  dependencies = [ serialx ] ++ serialx.optional-dependencies.esphome;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "samsung_exlink" ];
+
+  meta = {
+    description = "Async library to control Samsung consumer TVs over RS232";
+    homepage = "https://github.com/home-assistant-libs/samsung-exlink";
+    changelog = "https://github.com/home-assistant-libs/samsung-exlink/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 085921e791cd..6f8d04bb081f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18431,6 +18431,8 @@ self: super: with self; {
     inherit (pkgs) libsamplerate;
   };
 
+  samsung-exlink = callPackage ../development/python-modules/samsung-exlink { };
+
   samsungctl = callPackage ../development/python-modules/samsungctl { };
 
   samsungtvws = callPackage ../development/python-modules/samsungtvws { };
