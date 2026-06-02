From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minilzo: init at 1.2
Date: Tue, 02 Jun 2026 05:15:59 +0000
Message-ID: <526979.patch.078ee4f94068@nixpkgs.nixlore.dev>
In-Reply-To: <526979@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979/commits/078ee4f940680150715f756a3d505c31718dd7e1
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/minilzo/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/minilzo/default.nix

diff --git a/pkgs/development/python-modules/minilzo/default.nix b/pkgs/development/python-modules/minilzo/default.nix
new file mode 100644
index 000000000000..a17c6f084718
--- /dev/null
+++ b/pkgs/development/python-modules/minilzo/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "minilzo";
+  version = "1.2";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-TNzA3D6FWKKdim/tXGahrjyAFOEtCidVSJDEJI92sUE=";
+  };
+
+  build-system = [ setuptools ];
+
+  meta = {
+    description = "Library to deal with lzo files compressed with lzop";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.fidgetingbits ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 031d2cbd591d..4c9f5c385143 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10972,6 +10972,8 @@ self: super: with self; {
 
   minikerberos = callPackage ../development/python-modules/minikerberos { };
 
+  minilzo = callPackage ../development/python-modules/minilzo { };
+
   minimal-snowplow-tracker = callPackage ../development/python-modules/minimal-snowplow-tracker { };
 
   minimock = callPackage ../development/python-modules/minimock { };
