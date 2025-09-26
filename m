From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opentxl: init at 11.3.7
Date: Fri, 26 Sep 2025 02:23:17 +0000
Message-ID: <446211.patch.b4bd28b16031@nixpkgs.nixlore.dev>
In-Reply-To: <446211@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211/commits/b4bd28b16031036eecfffbff61c886e6e0beb1a0
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentxl/factorial-test.nix | 17 +++++
 pkgs/by-name/op/opentxl/factorial.txl      | 34 ++++++++++
 pkgs/by-name/op/opentxl/package.nix        | 77 ++++++++++++++++++++++
 3 files changed, 128 insertions(+)
 create mode 100644 pkgs/by-name/op/opentxl/factorial-test.nix
 create mode 100644 pkgs/by-name/op/opentxl/factorial.txl
 create mode 100644 pkgs/by-name/op/opentxl/package.nix

diff --git a/pkgs/by-name/op/opentxl/factorial-test.nix b/pkgs/by-name/op/opentxl/factorial-test.nix
new file mode 100644
index 000000000000..38978a720bf2
--- /dev/null
+++ b/pkgs/by-name/op/opentxl/factorial-test.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  runCommandNoCC,
+  opentxl,
+}:
+runCommandNoCC "opentxl-test"
+  {
+    nativeBuildInputs = [ opentxl ];
+    src = lib.sources.sourceByRegex ./. [
+      ".*.txl"
+    ];
+  }
+  ''
+    printf '10' > factorial.in
+    result=$(txl factorial.in $src/factorial.txl)
+    [[ "$result" -eq '3628800' ]] && touch $out
+  ''
diff --git a/pkgs/by-name/op/opentxl/factorial.txl b/pkgs/by-name/op/opentxl/factorial.txl
new file mode 100644
index 000000000000..f1eb406a6620
--- /dev/null
+++ b/pkgs/by-name/op/opentxl/factorial.txl
@@ -0,0 +1,34 @@
+% From: https://en.wikipedia.org/wiki/TXL_(programming_language)
+
+%Syntax specification
+define program
+   [number]
+end define
+
+%Transformation rules
+function main
+   replace [program]
+       p [number]
+   by
+       p [fact][fact0]
+end function
+
+function fact
+   replace [number]
+      n [number]
+   construct nMinusOne [number]
+      n [- 1]
+   where
+      n [> 1]
+   construct factMinusOne [number]
+      nMinusOne [fact]
+   by
+      n [* factMinusOne]
+end function
+
+function fact0
+ replace [number]
+      0
+ by
+      1
+end function
diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
new file mode 100644
index 000000000000..277be7f19c99
--- /dev/null
+++ b/pkgs/by-name/op/opentxl/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  turingplus,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opentxl";
+  version = "11.3.7";
+
+  src = fetchFromGitHub {
+    owner = "CordyJ";
+    repo = "OpenTxl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Gh0OEZ5pGhbxDIKYuBLdzUV7Ezn+7elm146ccpJ5bn8=";
+  };
+
+  nativeBuildInputs = [ turingplus ];
+
+  # Using -std=gnu89 to prevent errors that occur with default args
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89 -Wno-int-conversion";
+
+  postPatch = ''
+    # Replace hardcoded /bin/rm in various files
+    find . -type f -exec sed -i 's#/bin/rm#rm#g' {} +
+
+    # Replace hardcoded gcc references
+    substituteInPlace src/scripts/c/unix/{txlc,txl2c} \
+      --replace-fail gcc '${stdenv.cc}/bin/cc'
+
+    # Replace hardcoded FHS paths
+    substituteInPlace src/scripts/c/unix/* src/scripts/t/* \
+      --replace-fail '/usr/local/bin' "$out/bin" \
+      --replace-fail '/usr/local/lib/txl' "$out/lib"
+  '';
+
+  # Generate source files and enter directory
+  preBuild = ''
+    make csrc
+    cd csrc
+    makeFlagsArray+=(
+      CC="$CC"
+      LD="$CC"
+    )
+  '';
+
+  checkFlags = [ "-C test" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+    cp bin/* $out/bin/
+    cp lib/* $out/lib/
+
+    runHook postInstall
+  '';
+
+  passthru.tests.factorial = callPackage ./factorial-test.nix { opentxl = finalAttrs.finalPackage; };
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Open-source compiler for the Txl language";
+    mainProgram = "txl";
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
+    homepage = "https://github.com/CordyJ/OpenTxl";
+    downloadPage = "https://github.com/CordyJ/OpenTxl/releases";
+    changelog = "https://github.com/CordyJ/OpenTxl/releases/tag/v${finalAttrs.version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ MysteryBlokHed ];
+  };
+})
