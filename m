From: "Raza Hussain" <your.email@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] jj-fzf: 0.33.0 -> 0.34.0, fix missing runtime dependencies
Date: Wed, 29 Oct 2025 08:08:21 +0000
Message-ID: <456681.patch.fdfc0b01ba5b@nixpkgs.nixlore.dev>
In-Reply-To: <456681@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681/commits/fdfc0b01ba5bda0effbaa56a7d1dce6fa3c60fde
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current jj-fzf package only installs the main script, but the
application requires several additional files to function properly:

- lib/ directory with helper scripts (sourced by main script)
- preflight.sh and version.sh (referenced by main script)
- Manual page documentation (needed for --man option)

This commit fixes the package by:

1. Version bump: 0.33.0 -> 0.34.0

2. Added missing build dependencies:
   - pandoc: required to generate man page from markdown
   - python3: required by lib/gen-message.py
   - util-linux: provides 'column' command used by the tool

3. Added postPatch phase to:
   - Fix shebangs in all shell scripts including lib/ directory
   - Patch Makefile.mk to use absolute path for env

4. Added buildPhase to generate documentation using make

5. Enhanced installPhase to install all required files:
   - preflight.sh and version.sh helper scripts
   - Complete lib/ directory with all helper scripts
   - Generated man page in proper location

6. Updated wrapProgram to include python3 and util-linux in PATH

7. Changed platforms from 'all' to 'unix' (more appropriate)

Without these fixes, jj-fzf fails at runtime with missing file errors.
---
 pkgs/by-name/jj/jj-fzf/package.nix | 86 ++++++++++++++++++++++++++----
 1 file changed, 77 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index a29b23d63d93..8198438db036 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -8,30 +8,95 @@
   gnused,
   jujutsu,
   makeWrapper,
+  pandoc,
+  python3,
   stdenv,
+  util-linux,
 }:
 
 stdenv.mkDerivation rec {
   pname = "jj-fzf";
-  version = "0.33.0";
+  version = "0.34.0";
 
   src = fetchFromGitHub {
     owner = "tim-janik";
     repo = "jj-fzf";
-    tag = "v${version}";
-    hash = "sha256-iVgX2Lu06t1pCQl5ZGgl3+lTv4HAPKbD/83STDtYhdU=";
+    rev = "v${version}";
+    hash = "sha256-aJyKVMg/yI2CmAx5TxN0w670Rq26ESdLzESgh8Jr4nE=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    pandoc
+  ];
 
-  dontConfigure = true;
-  dontBuild = true;
+  buildInputs = [
+    bashInteractive
+    coreutils
+    fzf
+    gawk
+    gnused
+    jujutsu
+    python3
+    util-linux
+  ];
+
+  postPatch = ''
+    # Fix shebangs in all shell scripts
+    patchShebangs --build version.sh preflight.sh jj-fzf
+
+    # Patch scripts in lib directory
+    if [ -d lib ]; then
+      patchShebangs --build lib
+    fi
+
+    # Fix Makefile to use absolute path for env
+    substituteInPlace Makefile.mk \
+      --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Ensure all build tools are in PATH
+    export PATH=${
+      lib.makeBinPath [
+        bashInteractive
+        coreutils
+        fzf
+        gawk
+        gnused
+        jujutsu
+        python3
+        util-linux
+      ]
+    }:$PATH
+
+    # Generate the manual page
+    make doc/jj-fzf.1
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
+
+    # Install main script
     install -D jj-fzf $out/bin/jj-fzf
-    substituteInPlace $out/bin/jj-fzf \
-      --replace-fail "/usr/bin/env bash" "${lib.getExe bashInteractive}"
+
+    # Install required dependencies
+    install -D preflight.sh $out/bin/preflight.sh
+    install -D version.sh $out/bin/version.sh
+
+    # Install lib directory and its contents
+    mkdir -p $out/bin/lib
+    cp -r lib/* $out/bin/lib/
+
+    # Install documentation
+    mkdir -p $out/share/man/man1
+    install -D doc/jj-fzf.1 $out/share/man/man1/jj-fzf.1
+
+    # Wrap with dependencies
     wrapProgram $out/bin/jj-fzf \
       --prefix PATH : ${
         lib.makeBinPath [
@@ -41,8 +106,11 @@ stdenv.mkDerivation rec {
           gawk
           gnused
           jujutsu
+          python3
+          util-linux
         ]
       }
+
     runHook postInstall
   '';
 
@@ -51,6 +119,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tim-janik/jj-fzf";
     license = licenses.mpl20;
     maintainers = with maintainers; [ bbigras ];
-    platforms = platforms.all;
+    platforms = platforms.unix;
   };
 }
