From: "gkiviv" <georgkivivali7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gkc: init at 0.6.0
Date: Tue, 07 Apr 2026 09:06:47 +0000
Message-ID: <507538.patch.70d9b953aeec@nixpkgs.nixlore.dev>
In-Reply-To: <507538@nixpkgs.nixlore.dev>
References: <507538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507538/commits/70d9b953aeecae53444a0cab36a5f5ac037634c8
X-GitHub-Login: thngz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gk/gkc/package.nix | 47 +++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/gk/gkc/package.nix

diff --git a/pkgs/by-name/gk/gkc/package.nix b/pkgs/by-name/gk/gkc/package.nix
new file mode 100644
index 000000000000..7593ed236884
--- /dev/null
+++ b/pkgs/by-name/gk/gkc/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  flex,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gkc";
+  version = "0.6.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "tammet";
+    repo = "gkc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1hVE2IrUSDrpE1en+NPU4YCncBSqqS+fTz58r+P7wAE=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  postPatch = ''
+    substituteInPlace makefile --replace-fail "-static" ""
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp gkc $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A reasoning system for large knowledge bases. ";
+    homepage = "https://github.com/tammet/gkc";
+    license = lib.licenses.agpl3Only;
+    maintainers = [ lib.maintainers.thngz ];
+    platforms = lib.platforms.unix;
+    mainProgram = "gkc";
+  };
+})
