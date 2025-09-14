From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linyaps-box: init at 2.1.0
Date: Sun, 14 Sep 2025 11:04:54 +0000
Message-ID: <442883.patch.8be638759f35@nixpkgs.nixlore.dev>
In-Reply-To: <442883@nixpkgs.nixlore.dev>
References: <442883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442883/commits/8be638759f35fb3ca70c77c2309ae34a9273a4d6
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps-box/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/linyaps-box/package.nix

diff --git a/pkgs/by-name/li/linyaps-box/package.nix b/pkgs/by-name/li/linyaps-box/package.nix
new file mode 100644
index 000000000000..b46024969459
--- /dev/null
+++ b/pkgs/by-name/li/linyaps-box/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  cli11,
+  gtest,
+  libcap,
+  libseccomp,
+  nlohmann_json,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "linyaps-box";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenAtom-Linyaps";
+    repo = "linyaps-box";
+    rev = finalAttrs.version;
+    hash = "sha256-Pdhb7dwAabDfhxmEifZblxEi9F4OUIDPx1X07f2AwPE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    cli11
+    gtest
+    libcap
+    libseccomp
+    nlohmann_json
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "linyaps-box_ENABLE_SECCOMP" true)
+  ];
+
+  meta = {
+    description = "Simple OCI runtime mainly used by linyaps";
+    homepage = "https://github.com/OpenAtom-Linyaps/linyaps-box";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "ll-box";
+    maintainers = with lib.maintainers; [ wineee ];
+  };
+})
