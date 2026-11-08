From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzt: init at 1.8.10-unstable-2024-11-07
Date: Sun, 08 Nov 2026 16:49:54 +0000
Message-ID: <585000.patch.94d011cdef61@nixpkgs.nixlore.dev>
In-Reply-To: <585000@nixpkgs.nixlore.dev>
References: <585000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585000/commits/94d011cdef61a9c6a2d54b351e9307951f84dd48
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzt/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/li/libzt/package.nix

diff --git a/pkgs/by-name/li/libzt/package.nix b/pkgs/by-name/li/libzt/package.nix
new file mode 100644
index 000000000000..8d25d08ce5e3
--- /dev/null
+++ b/pkgs/by-name/li/libzt/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libzt";
+  version = "1.8.10-unstable-2024-11-07";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "zerotier";
+    repo = "libzt";
+    rev = "a707ea6ae0910efdc1125d04758c411e2e9ea4f9";
+    fetchSubmodules = true;
+    hash = "sha256-7XlMdyyo49fS1mXFll6SM0u5GH+HzxuDYbIpjjRJyvs=";
+  };
+
+  # Bundled prometheus-cpp-lite relies on <stdexcept> being included transitively,
+  # which no longer holds with recent libstdc++
+  postPatch = ''
+    for f in family.h registry.h; do
+      substituteInPlace ext/ZeroTierOne/ext/prometheus-cpp-lite-1.0/core/include/prometheus/$f \
+        --replace-fail '#pragma once' $'#pragma once\n#include <stdexcept>'
+    done
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    # upstream (and bundled lwip) still declare cmake_minimum_required(VERSION 3.0)
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+    # needs network access
+    (lib.cmakeBool "BUILD_HOST_SELFTEST" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ZeroTier library for embedding P2P virtual networking in applications";
+    homepage = "https://github.com/zerotier/libzt";
+    # BSL 1.1 whose Change Date (2026-01-01) has passed
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    platforms = lib.platforms.unix;
+  };
+})
