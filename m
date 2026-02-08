From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfsutils: init at 3.2.6
Date: Sun, 08 Feb 2026 21:34:41 +0000
Message-ID: <488494.patch.bbc4f8a7ffca@nixpkgs.nixlore.dev>
In-Reply-To: <488494@nixpkgs.nixlore.dev>
References: <488494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488494/commits/bbc4f8a7ffca8770fd65a278c2553f73240e01e9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hf/hfsutils/package.nix | 143 +++++++++++++++++++++++++++
 1 file changed, 143 insertions(+)
 create mode 100644 pkgs/by-name/hf/hfsutils/package.nix

diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
new file mode 100644
index 000000000000..ad5abaf72f3f
--- /dev/null
+++ b/pkgs/by-name/hf/hfsutils/package.nix
@@ -0,0 +1,143 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchDebianPatch,
+  testers,
+  autoreconfHook,
+  bash,
+  tcl,
+  tk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hfsutils";
+  version = "3.2.6";
+
+  src = fetchurl {
+    urls = [
+      "https://fossies.org/linux/misc/old/hfsutils-${finalAttrs.version}.tar.gz"
+      "https://ftp2.osuosl.org/pub/clfs/conglomeration/hfsutils/hfsutils-${finalAttrs.version}.tar.gz"
+      "ftp://ftp.mars.org/hfs/hfsutils-${finalAttrs.version}.tar.gz"
+    ];
+    hash = "sha256-vJ0i1tJSuSDsnN8Y4At2VaYYmz809C5Y1bsVKVcomEA=";
+  };
+
+  patches = [
+    # extern declarations of errno instead of errno.h include breaks linking
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "15";
+      patch = "0002-Fix-FTBFS-with-gcc-3.4.patch";
+      hash = "sha256-3xOuEFHJeuVBmdqT/fec1jOxdBiXoUFG7ixGztJlxic=";
+    })
+
+    # Support files > 2GB
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "15";
+      patch = "0003-Add-support-for-files-larger-than-2GB.patch";
+      hash = "sha256-vXRjfJE3mJZyt739Ji5PnMnb94X50QhF0gpwCxRYqc4=";
+    })
+
+    # Tcl-interfacing code is old, needs deprecated interp->result
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "15";
+      patch = "0004-Add-DUSE_INTERP_RESULT-to-DEFINES-in-Makefile.in.patch";
+      hash = "sha256-m0zDWZsMXcytaOyHUqo8Dbb5A9G2DyjX8TCGXvXVpmc=";
+    })
+
+    # Fix missing string.h include for strcmp
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname version;
+      debianRevision = "16";
+      patch = "0005-Fix-missing-inclusion-of-string.h-in-hpwd.c.patch";
+      hash = "sha256-PIksZZle+FCiexvecy4IOayNZD/X+Qa8DdE8Ej/p79U=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile.in \
+      --replace-fail 'exec hfssh' 'exec ${placeholder "out"}/bin/hfssh'
+  ''
+  # Overriding AR breaks cross
+  + ''
+    substituteInPlace libhfs/Makefile.in \
+      --replace-fail 'AR =' '#AR =' \
+      --replace-fail '$(AR) ' '$(AR) rc '
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    bash # allow /bin/sh shebang in hfs to get patched during fixupPhase
+    tcl
+    tk
+  ];
+
+  configureFlags = [
+    (lib.strings.withFeatureAs true "tcl" "${tcl}")
+    (lib.strings.withFeatureAs true "tk" "${tk}")
+  ];
+
+  # Tcl code doesn't pass const strings to API
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
+  enableParallelBuilding = true;
+
+  # Makefile.in expects already-existing target dirs
+  preInstall = ''
+    mkdir -p $out/{bin,share/man/man1}
+  '';
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  installCheckPhase =
+    let
+      diskLabel = "Test Disk";
+    in
+    ''
+      runHook preInstallCheck
+
+      # current volume is tracked in $HOME/.hcwd
+      export HOME=$(mktemp -d)
+
+      # Allow pipeline to fail here
+      set +o pipefail
+      yes | head -c 819200 > disk.hfs
+      set -o pipefail
+
+      $out/bin/hformat -l '${diskLabel}' disk.hfs
+
+      mount_output="$($out/bin/hmount disk.hfs)"
+      if ! echo "$mount_output" | grep "${diskLabel}"; then
+        echo "Label '${diskLabel}' not found" && exit 1
+      fi
+
+      runHook postInstallCheck
+    '';
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+    command = "hvol --version";
+  };
+
+  meta = {
+    description = "Tools for reading and writing Macintosh volumes";
+    longDescription = ''
+      HFS is the “Hierarchical File System”, the native volume format used on modern Macintosh computers.
+      hfsutils is the name of a comprehensive software package being developed to permit manipulation of
+      HFS volumes from UNIX and other systems.
+    '';
+    homepage = "https://www.mars.org/home/rob/proj/hfs/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.OPNA2608 ];
+    mainProgram = "hfs";
+    platforms = lib.platforms.unix;
+  };
+})
