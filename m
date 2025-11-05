From: "Kevin Brubeck Unhammer" <unhammer@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udpipe1: init at version 1.4.0
Date: Wed, 05 Nov 2025 13:21:32 +0000
Message-ID: <458819.patch.3af88017de31@nixpkgs.nixlore.dev>
In-Reply-To: <458819@nixpkgs.nixlore.dev>
References: <458819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458819/commits/3af88017de31f78c9a31ca3a5e19f9a26c857afc
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UDPipe is a trainable pipeline for natural language tokenizing,
tagging, lemmatizing and parsing Universal Treebanks and other CoNLL-U
files.

Upstream: https://github.com/ufal/udpipe?tab=readme-ov-file

Homepage: https://ufal.mff.cuni.cz/udpipe

(This package is named `udpipe1` because UDPipe 2 is a more or less
complete rewrite; UDPipe 1 is written in C++ and runs fast on CPU,
while UDPipe 2 is mostly written in Python and requires a GPU to run
reasonably quick, along with model incompatibilities.)
---
 pkgs/by-name/ud/udpipe1/package.nix | 69 +++++++++++++++++++++++++++++
 pkgs/by-name/ud/udpipe1/test.nix    | 10 +++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ud/udpipe1/package.nix
 create mode 100644 pkgs/by-name/ud/udpipe1/test.nix

diff --git a/pkgs/by-name/ud/udpipe1/package.nix b/pkgs/by-name/ud/udpipe1/package.nix
new file mode 100644
index 000000000000..f5864b23d03b
--- /dev/null
+++ b/pkgs/by-name/ud/udpipe1/package.nix
@@ -0,0 +1,69 @@
+# https://github.com/apertium/packaging/blob/main/tools/udpipe/debian
+{
+  callPackage,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  testers,
+  versionCheckHook,
+  udpipe1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "udpipe1";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "ufal";
+    repo = "udpipe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ekRuaQlNGv+7eFtwqbs6d6hy/b8uZpHq2ffcKPcre7U=";
+  };
+
+  doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  makeFlags = [
+    "VERBOSE=1"
+    "MODE=release"
+  ];
+  buildFlags = [
+    "exe"
+    "server"
+    "lib"
+  ];
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,lib}
+    cp -v udpipe $out/bin
+    cp -v rest_server/udpipe_server $out/bin
+    cp -v libudpipe.a $out/lib/
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion { package = udpipe1; };
+    run = callPackage ./test.nix { udpipe1 = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Trainable pipeline for tokenizing, tagging, lemmatizing and parsing Universal Treebanks and other CoNLL-U files";
+    homepage = "https://github.com/ufal/udpipe";
+    changelog = "https://github.com/ufal/udpipe/blob/${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ unhammer ];
+    mainProgram = "udpipe";
+    platforms = lib.platforms.all;
+    badPlatforms = [ "aarch64-linux" ]; # until https://github.com/ufal/cpp_builtem/pull/2 is merged
+  };
+})
diff --git a/pkgs/by-name/ud/udpipe1/test.nix b/pkgs/by-name/ud/udpipe1/test.nix
new file mode 100644
index 000000000000..da1177591ae2
--- /dev/null
+++ b/pkgs/by-name/ud/udpipe1/test.nix
@@ -0,0 +1,10 @@
+{ runCommand, udpipe1 }:
+
+runCommand "udpipe1-test-run"
+  {
+    nativeBuildInputs = [ udpipe1 ];
+  }
+  ''
+    diff -U3 --color=auto <(udpipe --version|head -n1) <(echo 'UDPipe version 1.3.1 (using UniLib 3.3.1,')
+    touch $out
+  ''
