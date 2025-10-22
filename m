From: "Jonathan Roemer" <jon@roemersoftworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] descope: init at 1.7.11
Date: Wed, 22 Oct 2025 19:25:16 +0000
Message-ID: <454651.patch.36883847e396@nixpkgs.nixlore.dev>
In-Reply-To: <454651@nixpkgs.nixlore.dev>
References: <454651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454651/commits/36883847e3962b0c16535ce078b2770b522a9b69
X-GitHub-Login: pid1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++
 .../python-modules/descope/default.nix        | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/descope/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dd06cef1f75a..a4750947b0e0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20295,6 +20295,11 @@
     githubId = 1219785;
     name = "Félix Baylac-Jacqué";
   };
+  pid1 = {
+    github = "pid1";
+    githubId = 4173362;
+    name = "Jonathan Roemer";
+  };
   piegames = {
     name = "piegames";
     email = "nix@piegames.de";
diff --git a/pkgs/development/python-modules/descope/default.nix b/pkgs/development/python-modules/descope/default.nix
new file mode 100644
index 000000000000..5988d42026ab
--- /dev/null
+++ b/pkgs/development/python-modules/descope/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  email-validator,
+  fetchPypi,
+  flask,
+  poetry-core,
+  pythonOlder,
+  pyjwt,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "descope";
+  version = "1.7.11";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-x4JsBweG7d6htBqDUfAMfgatOD+a03F5Pxa9y/BEFjA=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    cryptography
+    email-validator
+    pyjwt
+    requests
+  ];
+
+  optional-dependencies = {
+    flask = [ flask ];
+  };
+
+  pythonImportsCheck = [ "descope" ];
+
+  # Package does not include tests in distribution
+  doCheck = false;
+
+  # Skip runtime dependency check - liccheck is a dev dependency
+  dontCheckRuntimeDeps = true;
+
+  meta = with lib; {
+    description = "Descope Python SDK";
+    homepage = "https://descope.com/";
+    changelog = "https://github.com/descope/python-sdk/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc2a77471386..31343f0b63d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3630,6 +3630,8 @@ self: super: with self; {
 
   derpconf = callPackage ../development/python-modules/derpconf { };
 
+  descope = callPackage ../development/python-modules/descope { };
+
   desktop-entry-lib = callPackage ../development/python-modules/desktop-entry-lib { };
 
   desktop-notifier = callPackage ../development/python-modules/desktop-notifier { };
