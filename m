From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anarch-re: init at z2
Date: Mon, 28 Jul 2025 15:08:15 +0000
Message-ID: <429114.patch.bcf99f206955@nixpkgs.nixlore.dev>
In-Reply-To: <429114@nixpkgs.nixlore.dev>
References: <429114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429114/commits/bcf99f206955744f2a738888ad9bc5a830a20d42
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anarch-re/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/an/anarch-re/package.nix

diff --git a/pkgs/by-name/an/anarch-re/package.nix b/pkgs/by-name/an/anarch-re/package.nix
new file mode 100644
index 000000000000..7985c981e79a
--- /dev/null
+++ b/pkgs/by-name/an/anarch-re/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  sdl3,
+  pkg-config,
+  buildPackages,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "anarch-re";
+  version = "2";
+
+  src = fetchFromSourcehut {
+    owner = "~marcin-serwin";
+    repo = "anarch-re";
+    rev = "z${finalAttrs.version}";
+    hash = "sha256-k8zCLhcynVStaql4eGl0HFrLwF0WWfz4Prxn3x5Exxk=";
+  };
+
+  strictDeps = true;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sdl3
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  dontConfigure = true;
+
+  makeFlags = [
+    "EXE=${stdenv.hostPlatform.extensions.executable}"
+    "PREFIX=${placeholder "out"}"
+    "HOSTCC=$(CC_FOR_BUILD)"
+    "VERSION_NUMBER=${finalAttrs.version}" # TODO: Remove when updating to z3
+    "VERSION_SUFFIX=-nixpkgs"
+    "CFLAGS=-O3"
+  ];
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://git.sr.ht/~marcin-serwin/anarch-re";
+    description = "Public domain from-scratch suckless Doom clone";
+    maintainers = with lib.maintainers; [
+      dvn0
+      marcin-serwin
+    ];
+    license = lib.licenses.cc0;
+    platforms = lib.platforms.all;
+    mainProgram = "anarch-re";
+  };
+})
