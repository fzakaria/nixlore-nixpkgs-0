From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uammd: init at 3.1.0
Date: Tue, 09 Jun 2026 21:34:12 +0000
Message-ID: <530093.patch.3086f9f0040c@nixpkgs.nixlore.dev>
In-Reply-To: <530093@nixpkgs.nixlore.dev>
References: <530093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530093/commits/3086f9f0040c474950a196f62254e2a7c7f28833
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uammd/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ua/uammd/package.nix

diff --git a/pkgs/by-name/ua/uammd/package.nix b/pkgs/by-name/ua/uammd/package.nix
new file mode 100644
index 000000000000..0f73a8f1d5ed
--- /dev/null
+++ b/pkgs/by-name/ua/uammd/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "uammd";
+  version = "3.1.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "RaulPPelaez";
+    repo = "UAMMD";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-TgGtjERxor/82ueWbl4zW712MyoI7N7f6qloJg+mXRM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++14+ header-only fast generic multiscale CUDA Molecular Dynamics framework";
+    homepage = "https://github.com/RaulPPelaez/UAMMD";
+    changelog = "https://github.com/RaulPPelaez/UAMMD/blob/${finalAttrs.src.tag}/CHANGELOG.txt";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.linux;
+  };
+})
