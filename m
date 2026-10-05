From: "Colin King" <colin@hakuj.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shen-scheme: init at 0.50
Date: Mon, 05 Oct 2026 00:07:32 +0000
Message-ID: <570324.patch.f35a8a2e1a7c@nixpkgs.nixlore.dev>
In-Reply-To: <570324@nixpkgs.nixlore.dev>
References: <570324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570324/commits/f35a8a2e1a7c07bea89da2a36e9d56cefd1aea70
X-GitHub-Login: hakujin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the shen-scheme package, an implementation of the Shen programming
language hosted on Chez Scheme.
---
 pkgs/by-name/sh/shen-scheme/package.nix | 85 +++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/sh/shen-scheme/package.nix

diff --git a/pkgs/by-name/sh/shen-scheme/package.nix b/pkgs/by-name/sh/shen-scheme/package.nix
new file mode 100644
index 000000000000..87d7cbf63510
--- /dev/null
+++ b/pkgs/by-name/sh/shen-scheme/package.nix
@@ -0,0 +1,85 @@
+{
+  chez,
+  fetchurl,
+  lib,
+  libuuid,
+  lz4,
+  nix-update-script,
+  stdenv,
+  zlib,
+}:
+# necessary to match the makefile's expectations for pre-built chez and prevent
+# linker errors for ncurses and libiconv
+let
+  custom-chez = chez.override {
+    enableCurses = false;
+    enableIconv = false;
+    enableX11 = false;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "shen-scheme";
+  version = "0.50";
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/tizoc/shen-scheme/releases/download/v${finalAttrs.version}/shen-scheme-v${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-KVnulbS9g+AqiPEiDMSFf2bFWHpZKKvJ9+DRcTZHGYY=";
+  };
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+  dontStrip = true; # necessary to prevent runtime errors with chez
+
+  nativeBuildInputs = [
+    custom-chez
+  ];
+  buildInputs = [
+    lz4
+    zlib
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux libuuid;
+
+  makeFlags = [
+    "prefix=$(out)"
+
+    "csbinpath=${lib.getBin custom-chez}/bin"
+    "csboot=$(csbootpath)$(S)scheme.boot"
+    "csbootpath=$(csdir)$(S)$(m)"
+    "csdir=${custom-chez}/lib/csv${custom-chez.version}"
+    "cskernel="
+    "csversion=${custom-chez.version}"
+    "psboot=$(csbootpath)$(S)petite.boot"
+
+    "lz4="
+    "zlib="
+    "lz4dir=${lib.getLib lz4}/lib"
+    "zlibdir=${lib.getLib zlib}/lib"
+
+    # maximum chez optimization for the shen/scheme runtime
+    "SHEN_SCHEME_OPTIMIZE_LEVEL=3"
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    result="$("$out/bin/shen-scheme" eval -e "(+ 1 2)")"
+    test "$result"="3"
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/tizoc/shen-scheme";
+    description = "A Scheme port of the Shen language";
+    changelog = "https://github.com/tizoc/shen-scheme/blob/v${finalAttrs.version}/CHANGELOG.md";
+    platforms = custom-chez.meta.platforms;
+    maintainers = with lib.maintainers; [ hakujin ];
+    license = lib.licenses.bsd3;
+    mainProgram = "shen-scheme";
+  };
+})
