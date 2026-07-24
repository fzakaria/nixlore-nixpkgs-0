From: "will" <nxllyyy@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpz: init at 2.1.1
Date: Fri, 24 Jul 2026 19:58:32 +0000
Message-ID: <545358.patch.bf4132fb9b84@nixpkgs.nixlore.dev>
In-Reply-To: <545358@nixpkgs.nixlore.dev>
References: <545358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545358/commits/bf4132fb9b84405b6228b892c262a746cf37e8ac
X-GitHub-Login: BurntPineapple12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 pkgs/by-name/mp/mpz/package.nix | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpz/package.nix

diff --git a/pkgs/by-name/mp/mpz/package.nix b/pkgs/by-name/mp/mpz/package.nix
new file mode 100644
index 000000000000..f4188679f0d4
--- /dev/null
+++ b/pkgs/by-name/mp/mpz/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mpz";
+  version = "2.1.1";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "olegantonyan";
+    repo = "mpz";
+    tag = finalAttrs.version;
+    hash = "sha256-DCA7zMMmcNB10HJdfmn3xHN59yivqUyWAN6cNPuG63Y=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtsvg
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-include xlocale.h";
+
+  meta = {
+    description = "Folder player for big local music collections";
+    homepage = "https://github.com/olegantonyan/mpz";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "mpz";
+    maintainers = [
+      lib.maintainers.burntpineapple12
+    ];
+  };
+})
