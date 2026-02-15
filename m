From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.requests-hardened: init at 1.2.0
Date: Sun, 15 Feb 2026 09:08:55 +0000
Message-ID: <490605.patch.b10e3bac24af@nixpkgs.nixlore.dev>
In-Reply-To: <490605@nixpkgs.nixlore.dev>
References: <490605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490605/commits/b10e3bac24af1bf6b1a12b748c4d406297da52c3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index b9dfbe1dff97..5ced06fe0dc7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16488,6 +16488,8 @@ self: super: with self; {
 
   requests-gssapi = callPackage ../development/python-modules/requests-gssapi { };
 
+  requests-hardened = callPackage ../development/python-modules/requests-hardened { };
+
   requests-hawk = callPackage ../development/python-modules/requests-hawk { };
 
   requests-http-message-signatures =
