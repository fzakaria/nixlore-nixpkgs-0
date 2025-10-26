From: "iofq" <cjriddz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Sun, 26 Oct 2025 17:02:53 +0000
Message-ID: <455933.patch.de6b516d5b47@nixpkgs.nixlore.dev>
In-Reply-To: <455933@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933/commits/de6b516d5b473bebfb95f207d4835f66697880e0
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/nix-preflight.patch | 24 +++++++++++++++
 pkgs/by-name/jj/jj-fzf/package.nix         | 35 +++++++++++++++-------
 2 files changed, 48 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/jj/jj-fzf/nix-preflight.patch

diff --git a/pkgs/by-name/jj/jj-fzf/nix-preflight.patch b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
new file mode 100644
index 000000000000..417bb348a6c5
--- /dev/null
+++ b/pkgs/by-name/jj/jj-fzf/nix-preflight.patch
@@ -0,0 +1,24 @@
+diff --git a/preflight.sh b/preflight.sh
+index f1ed02fe60..43b9c365c5 100755
+--- a/preflight.sh
++++ b/preflight.sh
+@@ -78,19 +78,6 @@
+   test $(awk 'BEGIN{print(123)}') == 123 ||
+     __preflightish_die "Failed to find usable 'awk' executable in \$PATH"
+
+-# == Jujutsu ==
+-__preflightish_require "0.34" jj --version --ignore-working-copy
+-
+-# == fzf ==
+-__preflightish_require "0.65.2" fzf --version
+-
+-# == python3 ==
+-__preflightish_require "3.9" python3 --version
+-
+-# == column ==
+-command -v "column" > /dev/null 2>&1 ||
+-  __preflightish_die "Failed to find the 'column' executable in \$PATH"
+-
+ # == Success ==
+ [[ "${BASH_SOURCE[0]}" == "$0" ]] &&
+   echo "  OK         All preflight.sh checks passed"
diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index a29b23d63d93..e109571e1f28 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -8,42 +8,55 @@
   gnused,
   jujutsu,
   makeWrapper,
+  pandoc,
+  python3,
+  unixtools,
   stdenv,
 }:
 
 stdenv.mkDerivation rec {
   pname = "jj-fzf";
-  version = "0.33.0";
+  version = "0.34.0";
 
   src = fetchFromGitHub {
     owner = "tim-janik";
     repo = "jj-fzf";
     tag = "v${version}";
-    hash = "sha256-iVgX2Lu06t1pCQl5ZGgl3+lTv4HAPKbD/83STDtYhdU=";
+    hash = "sha256-aJyKVMg/yI2CmAx5TxN0w670Rq26ESdLzESgh8Jr4nE=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+  buildInputs = [ bashInteractive ];
+  nativeBuildInputs = [
+    bashInteractive
+    makeWrapper
+    pandoc
+    jujutsu
+  ];
 
   dontConfigure = true;
   dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    install -D jj-fzf $out/bin/jj-fzf
-    substituteInPlace $out/bin/jj-fzf \
-      --replace-fail "/usr/bin/env bash" "${lib.getExe bashInteractive}"
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  patches = [ ./nix-preflight.patch ];
+  postPatch = ''
+    substituteInPlace lib/gen-message.py \
+      --replace-fail '/usr/bin/env -S python3 -B' '${python3}/bin/python -B'
+    patchShebangs --build lib/*.sh
+    patchShebangs --host jj-fzf *.sh contrib/*.sh
+  '';
+  postInstall = ''
     wrapProgram $out/bin/jj-fzf \
       --prefix PATH : ${
         lib.makeBinPath [
-          bashInteractive
           coreutils
           fzf
           gawk
           gnused
           jujutsu
+          python3
+          unixtools.column
         ]
       }
-    runHook postInstall
   '';
 
   meta = with lib; {
