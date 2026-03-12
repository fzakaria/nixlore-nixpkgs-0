From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autodiff: init at 1.1.2
Date: Thu, 12 Mar 2026 18:41:41 +0000
Message-ID: <499339.patch.98222aace397@nixpkgs.nixlore.dev>
In-Reply-To: <499339@nixpkgs.nixlore.dev>
References: <499339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499339/commits/98222aace397b2885f4dff740e5c0865f857cbda
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autodiff/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/au/autodiff/package.nix

diff --git a/pkgs/by-name/au/autodiff/package.nix b/pkgs/by-name/au/autodiff/package.nix
new file mode 100644
index 000000000000..e5859b8bb848
--- /dev/null
+++ b/pkgs/by-name/au/autodiff/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  eigen,
+  catch2_3,
+  python3Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "autodiff";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "autodiff";
+    repo = "autodiff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hKIufS5o5tfsbVchwTJxms1n5Im1iTfY3KGWD1s5g9M=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    eigen
+    catch2_3
+    python3Packages.pybind11
+    python3Packages.distutils
+  ];
+
+  postPatch =
+    # https://github.com/autodiff/autodiff/pull/391
+    ''
+      substituteInPlace python/package/CMakeLists.txt \
+        --replace-fail PYTHON_EXECUTABLE Python_EXECUTABLE
+    '';
+
+  meta = {
+    description = "Automatic differentiation made easier for C++";
+    homepage = "https://github.com/autodiff/autodiff/tree/main";
+    maintainers = [ lib.maintainers.athas ];
+    license = lib.licenses.mit;
+  };
+})
