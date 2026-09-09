From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pytrash: init at 0.4.0
Date: Wed, 09 Sep 2026 09:18:33 +0000
Message-ID: <561542.patch.449ca46bfaec@nixpkgs.nixlore.dev>
In-Reply-To: <561542@nixpkgs.nixlore.dev>
References: <561542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561542/commits/449ca46bfaec174cacf237af7aea53244bf89ee1
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytrash/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytrash/default.nix

diff --git a/pkgs/development/python-modules/pytrash/default.nix b/pkgs/development/python-modules/pytrash/default.nix
new file mode 100644
index 000000000000..81549671176c
--- /dev/null
+++ b/pkgs/development/python-modules/pytrash/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytrash";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NSPC911";
+    repo = "pytrash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a52iwyV8wMzkw9O2ga9vSCbXjqpshd89qTmJbOrOj9k=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.11.28,<0.12.0' 'uv_build>=0.11.28'
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pytrash" ];
+
+  meta = {
+    changelog = "https://github.com/NSPC911/pytrash/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/NSPC911/pytrash";
+    description = "High level Cross-platform API for trash and recycle bin library";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kangazero ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 060410ed83ea..0173706741e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17328,6 +17328,8 @@ self: super: with self; {
 
   pytransportnswv2 = callPackage ../development/python-modules/pytransportnswv2 { };
 
+  pytrash = callPackage ../development/python-modules/pytrash { };
+
   pytricia = callPackage ../development/python-modules/pytricia { };
 
   pytrydan = callPackage ../development/python-modules/pytrydan { };
