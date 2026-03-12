From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.requests-hardened: init at 1.2.0
Date: Thu, 12 Mar 2026 10:46:54 +0000
Message-ID: <499213.patch.70f76cb8d780@nixpkgs.nixlore.dev>
In-Reply-To: <499213@nixpkgs.nixlore.dev>
References: <499213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499213/commits/70f76cb8d7801c7e9bd485989491b37e92f6ad3e
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b10e3bac24af1bf6b1a12b748c4d406297da52c3)
---
 .../requests-hardened/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-hardened/default.nix

diff --git a/pkgs/development/python-modules/requests-hardened/default.nix b/pkgs/development/python-modules/requests-hardened/default.nix
new file mode 100644
index 000000000000..d1078070bfc3
--- /dev/null
+++ b/pkgs/development/python-modules/requests-hardened/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  poetry-core,
+  requests,
+
+  pproxy,
+  pytest-socket,
+  pysocks,
+  trustme,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "requests-hardened";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "saleor";
+    repo = "requests-hardened";
+    tag = "v${version}";
+    hash = "sha256-J4xQY2W5upJQ3hrA2hjkw8voLpxNPpekNwmyMKKAVAo=";
+  };
+
+  build-system = [ poetry-core ];
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [
+    pproxy
+    pytest-socket
+    pysocks
+    trustme
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "requests_hardened" ];
+
+  meta = {
+    description = "Library that adds hardened behavior to python requests";
+    homepage = "https://github.com/saleor/requests-hardened";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27e0006e1741..45012fc1f0af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16194,6 +16194,8 @@ self: super: with self; {
 
   requests-gssapi = callPackage ../development/python-modules/requests-gssapi { };
 
+  requests-hardened = callPackage ../development/python-modules/requests-hardened { };
+
   requests-hawk = callPackage ../development/python-modules/requests-hawk { };
 
   requests-http-message-signatures =
