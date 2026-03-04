From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmaware: init at 2.8.0
Date: Wed, 04 Mar 2026 13:46:49 +0000
Message-ID: <496568.patch.d1c5dde9c639@nixpkgs.nixlore.dev>
In-Reply-To: <496568@nixpkgs.nixlore.dev>
References: <496568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496568/commits/d1c5dde9c639f48c9d8da9567cb0962213d3c362
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ners <ners@gmx.ch>
---
 pkgs/by-name/vm/vmaware/package.nix | 40 +++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/vm/vmaware/package.nix

diff --git a/pkgs/by-name/vm/vmaware/package.nix b/pkgs/by-name/vm/vmaware/package.nix
new file mode 100644
index 000000000000..1f99151f85bc
--- /dev/null
+++ b/pkgs/by-name/vm/vmaware/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vmaware";
+  version = "2.8.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kernelwernel";
+    repo = "VMAware";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KPjIk5nm27RcxGg3owfLVt+b1sL0y90IPPgeGv7fTgQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cross-platform C++ library and CLI tool for virtual machine detection";
+    homepage = "https://github.com/kernelwernel/VMAware";
+    changelog = "https://github.com/kernelwernel/VMAware/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ patrickdag ];
+    platforms = lib.platforms.linux;
+    mainProgram = "vmaware";
+  };
+})
