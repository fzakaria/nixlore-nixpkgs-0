From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dictlib: init at 1.1.5
Date: Wed, 17 Dec 2025 15:36:10 +0000
Message-ID: <471698.patch.4fb82dd46ef0@nixpkgs.nixlore.dev>
In-Reply-To: <471698@nixpkgs.nixlore.dev>
References: <471698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471698/commits/4fb82dd46ef0ffbd6a7b5f0a9b8f2f423529a5f9
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dictlib/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/dictlib/default.nix

diff --git a/pkgs/development/python-modules/dictlib/default.nix b/pkgs/development/python-modules/dictlib/default.nix
new file mode 100644
index 000000000000..c409aa66d47d
--- /dev/null
+++ b/pkgs/development/python-modules/dictlib/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "dictlib";
+  version = "1.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "srevenant";
+    repo = "dictlib";
+    # The project does not provide versioned Git tags.
+    # This commit sets the package version to 1.1.5 and was the latest commit at the time of packaging (2025).
+    rev = "f8b073cca2a4e5ac955c6818961a4e5146a5eb1e";
+    hash = "sha256-iYnCtjccZyDZOKW4VKouKLMH93/lpuVp7GwNQLFpkBc=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Lightweight add-on for dictionaries";
+    homepage = "https://github.com/srevenant/dictlib";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ bbenno ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88d368f6b266..8ec27bdc8dc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3811,6 +3811,8 @@ self: super: with self; {
 
   dictionaries = callPackage ../development/python-modules/dictionaries { };
 
+  dictlib = callPackage ../development/python-modules/dictlib { };
+
   dicttoxml = callPackage ../development/python-modules/dicttoxml { };
 
   dicttoxml2 = callPackage ../development/python-modules/dicttoxml2 { };
