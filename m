From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.sixelcrop: init at 0.1.9
Date: Sat, 06 Sep 2025 00:42:37 +0000
Message-ID: <440551.patch.eb8a4b0917a3@nixpkgs.nixlore.dev>
In-Reply-To: <440551@nixpkgs.nixlore.dev>
References: <440551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440551/commits/eb8a4b0917a38479708873584a6ca34d5993f096
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: renesat <self@renesat.me>
---
 .../python-modules/sixelcrop/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/sixelcrop/default.nix

diff --git a/pkgs/development/python-modules/sixelcrop/default.nix b/pkgs/development/python-modules/sixelcrop/default.nix
new file mode 100644
index 000000000000..7a972ce0618f
--- /dev/null
+++ b/pkgs/development/python-modules/sixelcrop/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "sixelcrop";
+  version = "0.1.9";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-1sBaxPvW4gH3lK3tEjAPtCdXMXLAVEof0lpIpmpbyG8=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [
+    "sixelcrop"
+  ];
+
+  meta = {
+    description = "Crop sixel images in sixel-space!";
+    homepage = "https://github.com/joouha/sixelcrop";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      euxane
+      renesat
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7d5d702dbad..b309d67c0776 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16740,6 +16740,8 @@ self: super: with self; {
 
   sixel = callPackage ../development/python-modules/sixel { };
 
+  sixelcrop = callPackage ../development/python-modules/sixelcrop { };
+
   sjcl = callPackage ../development/python-modules/sjcl { };
 
   skein = callPackage ../development/python-modules/skein { };
