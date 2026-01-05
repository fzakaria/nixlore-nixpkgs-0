From: "JollyDevelopment" <jolly.development@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.bencoding: init at 0.2.6
Date: Mon, 05 Jan 2026 00:13:06 +0000
Message-ID: <476994.patch.84960ef2b1c1@nixpkgs.nixlore.dev>
In-Reply-To: <476994@nixpkgs.nixlore.dev>
References: <476994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476994/commits/84960ef2b1c1405d0d0b5c3f003086cdfcea18f9
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bencoding/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/bencoding/default.nix

diff --git a/pkgs/development/python-modules/bencoding/default.nix b/pkgs/development/python-modules/bencoding/default.nix
new file mode 100644
index 000000000000..356ee5a1d71d
--- /dev/null
+++ b/pkgs/development/python-modules/bencoding/default.nix
@@ -0,0 +1,29 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildPythonPackage {
+  pname = "bencoding";
+  version = "0.2.6-unstable-2026-01-08";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "dust8";
+    repo = "bencoding";
+    rev = "6877fa64dc513c2a10aad1cc1a957050f708a62c";
+    hash = "sha256-faB4c++MfWXjj3pxMLqe/mwD+ry6/3EpZl1wZE4vyDI=";
+  };
+
+  meta = {
+    description = "Bencoding is a Bcode library for Python3.";
+    homepage = "https://github.com/dust8/bencoding";
+    license = with lib; [
+      licenses.mit
+    ];
+    maintainers = [
+      lib.maintainers.JollyDevelopment
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3cc9852d57ac..85018b342d30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1932,6 +1932,8 @@ self: super: with self; {
     bencodetools = pkgs.bencodetools;
   };
 
+  bencoding = callPackage ../development/python-modules/bencoding { };
+
   beniget = callPackage ../development/python-modules/beniget { };
 
   benqprojector = callPackage ../development/python-modules/benqprojector { };
