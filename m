From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unxip: init at 3.3
Date: Sun, 12 Apr 2026 11:13:19 +0000
Message-ID: <509238.patch.38dec4474843@nixpkgs.nixlore.dev>
In-Reply-To: <509238@nixpkgs.nixlore.dev>
References: <509238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509238/commits/38dec44748436e84ff54f745a3ad5a84adfcad5a
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unxip/package.nix | 60 +++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/un/unxip/package.nix

diff --git a/pkgs/by-name/un/unxip/package.nix b/pkgs/by-name/un/unxip/package.nix
new file mode 100644
index 000000000000..33b5675f9381
--- /dev/null
+++ b/pkgs/by-name/un/unxip/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  getopt,
+  stdenv,
+  swift,
+  swiftpm,
+  versionCheckHook,
+  xz, # liblzma
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unxip";
+  version = "3.3";
+
+  src = fetchFromGitHub {
+    owner = "saagarjha";
+    repo = "unxip";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+DYqb4Y2jqWEMungO+rE1UzMXLuAWAzsx6s0mbtOkR4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    zlib
+    xz
+    getopt
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    binPath="$(swiftpmBinPath)"
+    mkdir -p $out/bin
+    cp $binPath/unxip $out/bin/
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Fast Xcode unarchiver";
+    homepage = "https://github.com/saagarjha/unxip";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
+    mainProgram = "unxip";
+  };
+})
