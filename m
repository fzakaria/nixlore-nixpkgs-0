From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httpx-aiohttp: init at 0.1.8
Date: Sun, 20 Jul 2025 18:12:06 +0000
Message-ID: <426983.patch.53042a3cf6a9@nixpkgs.nixlore.dev>
In-Reply-To: <426983@nixpkgs.nixlore.dev>
References: <426983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426983/commits/53042a3cf6a9241e2db761c327c7e4ae45ab3639
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpx-aiohttp/default.nix  | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/httpx-aiohttp/default.nix

diff --git a/pkgs/development/python-modules/httpx-aiohttp/default.nix b/pkgs/development/python-modules/httpx-aiohttp/default.nix
new file mode 100644
index 000000000000..aee6166157f6
--- /dev/null
+++ b/pkgs/development/python-modules/httpx-aiohttp/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  aiohttp,
+  httpx,
+}:
+
+buildPythonPackage rec {
+  pname = "httpx-aiohttp";
+  version = "0.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "karpetrosyan";
+    repo = "httpx-aiohttp";
+    tag = version;
+    hash = "sha256-Fdu8aKsXWggRkc/512OBEiEwWNAajrhjfG/+v4+cows=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "requires = [\"hatchling\", \"hatch-fancy-pypi-readme\"]" \
+      "requires = [\"hatchling\"]"
+  '';
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    aiohttp
+    httpx
+  ];
+
+  pythonImportsCheck = [
+    "httpx_aiohttp"
+  ];
+
+  meta = {
+    description = "Transports for httpx to work atop aiohttp";
+    homepage = "https://github.com/karpetrosyan/httpx-aiohttp/";
+    changelog = "https://github.com/karpetrosyan/httpx-aiohttp/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6d116bda71e..ed756aec93ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6701,6 +6701,8 @@ self: super: with self; {
 
   httpx = callPackage ../development/python-modules/httpx { };
 
+  httpx-aiohttp = callPackage ../development/python-modules/httpx-aiohttp { };
+
   httpx-auth = callPackage ../development/python-modules/httpx-auth { };
 
   httpx-ntlm = callPackage ../development/python-modules/httpx-ntlm { };
