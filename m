From: "mrbenjadmin" <ben.strachan1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastent: init at 1.1
Date: Sat, 16 May 2026 21:57:27 +0000
Message-ID: <521107.patch.110ba1836eeb@nixpkgs.nixlore.dev>
In-Reply-To: <521107@nixpkgs.nixlore.dev>
References: <521107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521107/commits/110ba1836eeb9429bd44115c795651eb8fa0fcf3
X-GitHub-Login: mrbenjadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastent/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/fa/fastent/package.nix

diff --git a/pkgs/by-name/fa/fastent/package.nix b/pkgs/by-name/fa/fastent/package.nix
new file mode 100644
index 000000000000..0cca72cb3f46
--- /dev/null
+++ b/pkgs/by-name/fa/fastent/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fastent";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "iczelia";
+    repo = "fastent";
+    rev = finalAttrs.version;
+    hash = "sha256-OxK/5CiQO8mAgRQbP51naHFvo2ZqVrNt55mCnz0klpY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # for LTO
+    export AR="${stdenv.cc.targetPrefix}gcc-ar"
+    export NM="${stdenv.cc.targetPrefix}gcc-nm"
+    export RANLIB="${stdenv.cc.targetPrefix}gcc-ranlib"
+  '';
+
+  configureFlags = [
+    "--enable-lto"
+  ];
+
+  meta = {
+    description = "A faster utility for entropy estimation";
+    homepage = "https://github.com/iczelia/fastent";
+    changelog = "https://github.com/iczelia/fastent/blob/${finalAttrs.version}/NEWS";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mrbenjadmin ];
+    platforms = lib.platforms.all;
+    mainProgram = "fastent";
+  };
+})
