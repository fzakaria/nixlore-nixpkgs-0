From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.fake-http-header: init at 0.3.5-unstable-2025-07-09
Date: Fri, 03 Jul 2026 08:46:55 +0000
Message-ID: <538059.patch.d42663c1e2cd@nixpkgs.nixlore.dev>
In-Reply-To: <538059@nixpkgs.nixlore.dev>
References: <538059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538059/commits/d42663c1e2cd886b499b53c5da581047909fcc90
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generates random request fields for a http request header

https://github.com/MichaelTatarski/fake-http-header
---
 .../fake-http-header/default.nix              | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/fake-http-header/default.nix

diff --git a/pkgs/development/python-modules/fake-http-header/default.nix b/pkgs/development/python-modules/fake-http-header/default.nix
new file mode 100644
index 000000000000..9f5e78110fe4
--- /dev/null
+++ b/pkgs/development/python-modules/fake-http-header/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fake-http-header";
+  version = "0.3.5-unstable-2025-07-09";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MichaelTatarski";
+    repo = "fake-http-header";
+    # https://github.com/MichaelTatarski/fake-http-header/issues/4
+    rev = "0f110477d3ecae916e88608a123360227bfb6109";
+    hash = "sha256-CznvDjzUeA0THsiIhuzvEDb4gXsP8IujpSCjt857qSo=";
+  };
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "fake_http_header" ];
+
+  meta = with lib; {
+    description = "Generates random request fields for a http request header";
+    homepage = "https://github.com/MichaelTatarski/fake-http-header";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a2f579f4ce4..e1566f213be7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5503,6 +5503,8 @@ self: super: with self; {
     };
   };
 
+  fake-http-header = callPackage ../development/python-modules/fake-http-header { };
+
   fake-useragent = callPackage ../development/python-modules/fake-useragent { };
 
   faker = callPackage ../development/python-modules/faker { };
