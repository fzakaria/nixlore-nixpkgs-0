From: =?utf-8?q?Viktor_Poceduli=C4=87?= <kvik@a-b.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pylucidio: init at 2.4.0
Date: Sun, 20 Jul 2025 15:26:03 +0000
Message-ID: <426961.patch.04a4f35d70f4@nixpkgs.nixlore.dev>
In-Reply-To: <426961@nixpkgs.nixlore.dev>
References: <426961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426961/commits/04a4f35d70f460b73a5946ef5ae77c05b0576164
X-GitHub-Login: okvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylucidio/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylucidio/default.nix

diff --git a/pkgs/development/python-modules/pylucidio/default.nix b/pkgs/development/python-modules/pylucidio/default.nix
new file mode 100644
index 000000000000..8a0d0e8d02eb
--- /dev/null
+++ b/pkgs/development/python-modules/pylucidio/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchzip,
+  pdm-backend,
+  pyserial,
+}:
+
+buildPythonPackage rec {
+  pname = "pylucidio";
+  version = "2.4";
+  pyproject = true;
+
+  src = fetchzip {
+    url = "https://www.lucid-control.com/wp-content/uploads/Software/LucidControlAPI/PyLucidIo/${version}/pyLucidIo-${version}.zip";
+    hash = "sha256-uIG5f26oXPSpWkqZSq5Voq7hZwUkQ1oQQutpxDYW834=";
+    stripRoot = false;
+  };
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tar xf $src/pylucidio-${version}*.tar.gz
+    sourceRoot=$(echo pylucidio-${version}*)
+
+    runHook postUnpack
+  '';
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [ pyserial ];
+
+  pythonImportsCheck = [ "lucidIo" ];
+
+  meta = {
+    description = "LucidControl USB IO Module Package";
+    homepage = "https://www.lucid-control.com";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kvik ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6d116bda71e..c0c4264546a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13137,6 +13137,8 @@ self: super: with self; {
 
   pylsqpack = callPackage ../development/python-modules/pylsqpack { };
 
+  pylucidio = callPackage ../development/python-modules/pylucidio { };
+
   pylutron = callPackage ../development/python-modules/pylutron { };
 
   pylutron-caseta = callPackage ../development/python-modules/pylutron-caseta { };
