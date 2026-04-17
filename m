From: "chordtoll" <git@chordtoll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pythonPackages.isocodes: init at 2025.8.25
Date: Fri, 17 Apr 2026 02:49:38 +0000
Message-ID: <510770.patch.eea170616fb6@nixpkgs.nixlore.dev>
In-Reply-To: <510770@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770/commits/eea170616fb67fa9deb9972f95bc43da2efdefaf
X-GitHub-Login: chordtoll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/isocodes/default.nix       | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/isocodes/default.nix

diff --git a/pkgs/development/python-modules/isocodes/default.nix b/pkgs/development/python-modules/isocodes/default.nix
new file mode 100644
index 000000000000..2026da1a5061
--- /dev/null
+++ b/pkgs/development/python-modules/isocodes/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "isocodes";
+  version = "2025.8.25";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+
+    hash = "sha256-xayFWmml1Op/m1eB8X1sD3CQXTjpJBgsJjyKAPnblKI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    changelog = "https://github.com/Atem18/isocodes/releases/tag/${finalAttrs.version}";
+    description = "Lists of ISO standard codes (country, language, etc.)";
+    homepage = "https://github.com/Atem18/isocodes";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ chordtoll ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 529b4854e31b..41a8d3b7efc8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7741,6 +7741,8 @@ self: super: with self; {
 
   iso8601 = callPackage ../development/python-modules/iso8601 { };
 
+  isocodes = callPackage ../development/python-modules/isocodes { };
+
   isodate = callPackage ../development/python-modules/isodate { };
 
   isoduration = callPackage ../development/python-modules/isoduration { };
