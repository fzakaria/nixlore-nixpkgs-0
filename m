From: "neural-blade" <64137177+neural-blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dealii: init at 9.7.1
Date: Sat, 14 Feb 2026 15:41:56 +0000
Message-ID: <490423.patch.5554b6d09006@nixpkgs.nixlore.dev>
In-Reply-To: <490423@nixpkgs.nixlore.dev>
References: <490423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490423/commits/5554b6d090066dee6f4c29bb5a51a9671b11588f
X-GitHub-Login: carmelosca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dealii/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/de/dealii/package.nix

diff --git a/pkgs/by-name/de/dealii/package.nix b/pkgs/by-name/de/dealii/package.nix
new file mode 100644
index 000000000000..aa3af4742cfc
--- /dev/null
+++ b/pkgs/by-name/de/dealii/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  boost,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dealii";
+  version = "9.7.1";
+
+  src = fetchFromGitHub {
+    owner = "dealii";
+    repo = "dealii";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hy7Z9DUcSv/k5UU5TOfYzCIEiKXBZZEUrRnJ7jN1gus=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boost ];
+
+  meta = {
+    homepage = "https://dealii.org/";
+    description = "C++ software library supporting the creation of finite element codes";
+    longDescription = ''
+      deal.II is a C++ program library targeted at the computational solution of
+      partial differential equations using adaptive finite elements.
+      It uses state-of-the-art programming techniques to offer you a modern interface
+      to the complex data structures and algorithms required.
+    '';
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ neural-blade ];
+    platforms = lib.platforms.unix;
+  };
+})
