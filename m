From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] qdldl: init at 0.1.8
Date: Thu, 07 Aug 2025 08:05:43 +0000
Message-ID: <431680.patch.c1513a4fd706@nixpkgs.nixlore.dev>
In-Reply-To: <431680@nixpkgs.nixlore.dev>
References: <431680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431680/commits/c1513a4fd70640aea4ce53fe9b3c99b4bde19990
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdldl/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/qd/qdldl/package.nix

diff --git a/pkgs/by-name/qd/qdldl/package.nix b/pkgs/by-name/qd/qdldl/package.nix
new file mode 100644
index 000000000000..b48088f8ab4b
--- /dev/null
+++ b/pkgs/by-name/qd/qdldl/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qdldl";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "osqp";
+    repo = "qdldl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qCeOs4UjZLuqlbiLgp6BMxvw4niduCPDOOqFt05zi2E=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Free LDL factorisation routine";
+    homepage = "https://github.com/osqp/qdldl";
+    changelog = "https://github.com/osqp/qdldl/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "qdldl";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+})
