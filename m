From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] frigg: init at 0-unstable-2025-07-05
Date: Sat, 19 Jul 2025 22:01:49 +0000
Message-ID: <426772.patch.3a634e1b59d7@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/3a634e1b59d79002007c29316993db0b882d84fc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frigg/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/fr/frigg/package.nix

diff --git a/pkgs/by-name/fr/frigg/package.nix b/pkgs/by-name/fr/frigg/package.nix
new file mode 100644
index 000000000000..fd31d021bcd8
--- /dev/null
+++ b/pkgs/by-name/fr/frigg/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoLibc,
+  buildPackages,
+  gtest,
+  meson,
+  ninja,
+  pkg-config,
+}:
+stdenvNoLibc.mkDerivation {
+  pname = "frigg";
+  version = "0-unstable-2025-07-05";
+
+  src = fetchFromGitHub {
+    owner = "managarm";
+    repo = "frigg";
+    rev = "d4d587ccc92cf00abf8b0af5c7469b099a26a0a8";
+    sha256 = "sha256-7Yplmw/AqOFvOlzfOB83r1eLprjdSpHQdeScErrY0Wo=";
+  };
+
+  # We need these to be in depsBuildBuild so that tests can be built against
+  # the host toolchain. frigg is a header-only library, and a dependency of
+  # mlibc, so it needs to be built with stdenvNoLibc.
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    meson
+  ];
+
+  nativeBuildInputs = [
+    ninja
+    pkg-config
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    gtest
+  ];
+
+  meta = {
+    description = "Lightweight C++ utilities and algorithms for system programming";
+    homepage = "https://github.com/managarm/frigg";
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ lzcunt ];
+  };
+}
