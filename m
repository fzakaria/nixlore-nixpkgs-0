From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openddl-parser: init at 0.5.2
Date: Tue, 07 Oct 2025 16:18:30 +0000
Message-ID: <449554.patch.8085b896b5f1@nixpkgs.nixlore.dev>
In-Reply-To: <449554@nixpkgs.nixlore.dev>
References: <449554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449554/commits/8085b896b5f148ba38e26387a1644946176f5f78
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openddl-parser/package.nix | 36 ++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/op/openddl-parser/package.nix

diff --git a/pkgs/by-name/op/openddl-parser/package.nix b/pkgs/by-name/op/openddl-parser/package.nix
new file mode 100644
index 000000000000..2535336dab89
--- /dev/null
+++ b/pkgs/by-name/op/openddl-parser/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openddl-parser";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "kimkulling";
+    repo = "openddl-parser";
+    rev = "v${version}";
+    hash = "sha256-0tiguBuOJe4NSM9jf4+u+W+nfq55ZCjrGvQ4SGNJLpE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Cimple and fast OpenDDL Parser";
+    homepage = "https://github.com/kimkulling/openddl-parser";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.unix;
+  };
+}
