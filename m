From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mdcat: move to by-name
Date: Tue, 06 Oct 2026 12:02:23 +0000
Message-ID: <570855.patch.220fa0d26650@nixpkgs.nixlore.dev>
In-Reply-To: <570855@nixpkgs.nixlore.dev>
References: <570855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570855/commits/220fa0d26650518cec01b6387332a83fc95ec822
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdcat/package.nix | 72 +++++++++++++++++++++++++++++
 pkgs/tools/text/mdcat/default.nix | 75 -------------------------------
 pkgs/top-level/all-packages.nix   |  4 --
 3 files changed, 72 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/md/mdcat/package.nix
 delete mode 100644 pkgs/tools/text/mdcat/default.nix

diff --git a/pkgs/by-name/md/mdcat/package.nix b/pkgs/by-name/md/mdcat/package.nix
new file mode 100644
index 000000000000..778e735d4c4d
--- /dev/null
+++ b/pkgs/by-name/md/mdcat/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  curl,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  asciidoctor,
+  openssl,
+  installShellFiles,
+  makeWrapper,
+  fzf,
+  less,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mdcat";
+  version = "2.18.0";
+
+  src = fetchFromGitHub {
+    owner = "BIRSAx2";
+    repo = "mdcat";
+    rev = "mdcat-${version}";
+    hash = "sha256-wCWyOSiKvKEJltswRoZuzo+6Pfs+dS4V7uCCXukB7aE=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    asciidoctor
+    installShellFiles
+    makeWrapper
+  ];
+  buildInputs = [
+    curl
+    openssl
+  ];
+
+  cargoHash = "sha256-ujwqV0LSHxW9lWigHr7B6CeSL3PAVWgc2g4ZggNpHJg=";
+
+  nativeCheckInputs = [
+    # mdpick test pipes through `less -r`
+    # Upstream fix: https://github.com/BIRSAx2/mdcat/pull/54
+    # Can be removed when upstream is merged and released
+    less
+  ];
+
+  postInstall = ''
+    installManPage $releaseDir/build/mdcat-*/out/mdcat.1
+    ln -sr $out/bin/{mdcat,mdless}
+    ln -sr $out/bin/{mdcat,mdpick}
+    wrapProgram $out/bin/mdpick --suffix PATH : ${lib.makeBinPath [ fzf ]}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for bin in mdcat mdless mdpick; do
+      installShellCompletion --cmd $bin \
+        --bash <($out/bin/$bin --completions bash) \
+        --fish <($out/bin/$bin --completions fish) \
+        --zsh <($out/bin/$bin --completions zsh)
+    done
+  '';
+
+  meta = {
+    description = "cat for markdown";
+    homepage = "https://github.com/BIRSAx2/mdcat";
+    changelog = "https://github.com/BIRSAx2/mdcat/releases/tag/mdcat-${version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      SuperSandro2000
+      giomf
+    ];
+  };
+}
diff --git a/pkgs/tools/text/mdcat/default.nix b/pkgs/tools/text/mdcat/default.nix
deleted file mode 100644
index 35324599553c..000000000000
--- a/pkgs/tools/text/mdcat/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  curl,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  asciidoctor,
-  openssl,
-  ansi2html,
-  less,
-  installShellFiles,
-  makeWrapper,
-  fzf,
-  less,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mdcat";
-  version = "2.18.0";
-
-  src = fetchFromGitHub {
-    owner = "BIRSAx2";
-    repo = "mdcat";
-    rev = "mdcat-${version}";
-    hash = "sha256-wCWyOSiKvKEJltswRoZuzo+6Pfs+dS4V7uCCXukB7aE=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    asciidoctor
-    installShellFiles
-    makeWrapper
-  ];
-  buildInputs = [
-    curl
-    openssl
-  ];
-
-  cargoHash = "sha256-ujwqV0LSHxW9lWigHr7B6CeSL3PAVWgc2g4ZggNpHJg=";
-
-  nativeCheckInputs = [
-    ansi2html
-    # mdpick test pipes through `less -r`
-    # Upstream fix: https://github.com/BIRSAx2/mdcat/pull/54
-    # Can be removed when upstream is merged and released
-    less
-  ];
-
-  postInstall = ''
-    installManPage $releaseDir/build/mdcat-*/out/mdcat.1
-    ln -sr $out/bin/{mdcat,mdless}
-    ln -sr $out/bin/{mdcat,mdpick}
-    wrapProgram $out/bin/mdpick --suffix PATH : ${lib.makeBinPath [ fzf ]}
-  ''
-  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    for bin in mdcat mdless mdpick; do
-      installShellCompletion --cmd $bin \
-        --bash <($out/bin/$bin --completions bash) \
-        --fish <($out/bin/$bin --completions fish) \
-        --zsh <($out/bin/$bin --completions zsh)
-    done
-  '';
-
-  meta = {
-    description = "cat for markdown";
-    homepage = "https://github.com/BIRSAx2/mdcat";
-    changelog = "https://github.com/BIRSAx2/mdcat/releases/tag/mdcat-${version}";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      SuperSandro2000
-      giomf
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29453644aeb6..824e15673cb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2297,10 +2297,6 @@ with pkgs;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
 
-  mdcat = callPackage ../tools/text/mdcat {
-    inherit (python3Packages) ansi2html;
-  };
-
   mhonarc = perlPackages.MHonArc;
 
   nanoemoji = with python3Packages; toPythonApplication nanoemoji;
