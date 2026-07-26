From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maia3: init at 1e13597c42d4858b7cfd7cfdae01e297263364b2
Date: Sun, 26 Jul 2026 02:16:14 +0000
Message-ID: <545823.patch.089a87b1ee55@nixpkgs.nixlore.dev>
In-Reply-To: <545823@nixpkgs.nixlore.dev>
References: <545823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545823/commits/089a87b1ee5522cace9d8ff543f3ef4c9dd225c3
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maia3/package.nix             |  3 ++
 .../python-modules/maia3/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ma/maia3/package.nix
 create mode 100644 pkgs/development/python-modules/maia3/default.nix

diff --git a/pkgs/by-name/ma/maia3/package.nix b/pkgs/by-name/ma/maia3/package.nix
new file mode 100644
index 000000000000..2e0017f2d4f5
--- /dev/null
+++ b/pkgs/by-name/ma/maia3/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.maia3
diff --git a/pkgs/development/python-modules/maia3/default.nix b/pkgs/development/python-modules/maia3/default.nix
new file mode 100644
index 000000000000..fd8cc88b1168
--- /dev/null
+++ b/pkgs/development/python-modules/maia3/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  huggingface-hub,
+  numpy,
+  chess,
+  torch,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "maia3";
+  version = "0.1.0-unstable-2026-05-25";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CSSLab";
+    repo = "maia3";
+    rev = "1e13597c42d4858b7cfd7cfdae01e297263364b2";
+    hash = "sha256-gDgZTetHVB+KVKNJvAdcgjfvUBNwvWbDra1D8gQDvw8=";
+  };
+
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"python-chess"' '"chess"'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    huggingface-hub
+    numpy
+    chess
+    torch
+  ];
+
+  pythonImportsCheck = [ "maia3" ];
+
+  meta = {
+    description = "Inference tools for Maia3 chess models";
+    homepage = "https://github.com/CSSLab/maia3";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ malix ];
+    mainProgram = "maia3-uci";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69f0a68415c2..938277c0e051 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10302,6 +10302,8 @@ self: super: with self; {
 
   mahotas = callPackage ../development/python-modules/mahotas { };
 
+  maia3 = callPackage ../development/python-modules/maia3 { };
+
   mail-parser = callPackage ../development/python-modules/mail-parser { };
 
   mailbits = callPackage ../development/python-modules/mailbits { };
