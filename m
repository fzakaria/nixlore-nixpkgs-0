From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ng-log: init at 0.8.2
Date: Wed, 17 Sep 2025 16:03:39 +0000
Message-ID: <443790.patch.9ab8cd3ca059@nixpkgs.nixlore.dev>
In-Reply-To: <443790@nixpkgs.nixlore.dev>
References: <443790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443790/commits/9ab8cd3ca059162d39216e9d9e8927352df311d2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ng-log/package.nix | 45 ++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ng/ng-log/package.nix

diff --git a/pkgs/by-name/ng/ng-log/package.nix b/pkgs/by-name/ng/ng-log/package.nix
new file mode 100644
index 000000000000..a1dcc629625d
--- /dev/null
+++ b/pkgs/by-name/ng/ng-log/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gflags,
+  pkgsBuildHost,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ng-log";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "ng-log";
+    repo = "ng-log";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NUMb65joJO+/NO/KlI7tQU2QnVMCxkJ5qqiaRuDjz6A=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/logging_unittest.cc \
+      --replace-fail "/usr/bin/true" "${pkgsBuildHost.coreutils}/bin/true"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  propagatedBuildInputs = [ gflags ];
+
+  cmakeFlags = [
+    "-DWITH_UNWIND=OFF"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "C++ library for application-level logging";
+    homepage = "https://ng-log.github.io/ng-log";
+    changelog = "https://github.com/ng-log/ng-log/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
