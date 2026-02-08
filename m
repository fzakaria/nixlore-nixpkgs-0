From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra-ant-logger: rename from hydraAntLogger
Date: Sun, 08 Feb 2026 12:00:21 +0000
Message-ID: <488296.patch.6de60d5d0311@nixpkgs.nixlore.dev>
In-Reply-To: <488296@nixpkgs.nixlore.dev>
References: <488296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488296/commits/6de60d5d0311aee078fae7ee9d316702d5dee483
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo is called hydra-ant-logger, so this is probably another package name relic.
---
 pkgs/by-name/hy/hydra-ant-logger/package.nix | 44 ++++++++++++++++++++
 pkgs/by-name/hy/hydraAntLogger/package.nix   | 44 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 45 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/hy/hydra-ant-logger/package.nix
 delete mode 100644 pkgs/by-name/hy/hydraAntLogger/package.nix

diff --git a/pkgs/by-name/hy/hydra-ant-logger/package.nix b/pkgs/by-name/hy/hydra-ant-logger/package.nix
new file mode 100644
index 000000000000..2e643dc3a971
--- /dev/null
+++ b/pkgs/by-name/hy/hydra-ant-logger/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ant,
+  jdk,
+  stripJavaArchivesHook,
+}:
+
+stdenv.mkDerivation {
+  pname = "hydra-ant-logger";
+  version = "2010.2";
+
+  src = fetchFromGitHub {
+    owner = "NixOS";
+    repo = "hydra-ant-logger";
+    rev = "dae3224f4ed42418d3492bdf5bee4f825819006f";
+    hash = "sha256-5oQ/jZfz7izTcYR+N801HYh4lH2MF54PCMnmA4CpRwc=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    jdk
+    stripJavaArchivesHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir lib
+    ant
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 *.jar -t $out/share/java
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/NixOS/hydra-ant-logger";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/hy/hydraAntLogger/package.nix b/pkgs/by-name/hy/hydraAntLogger/package.nix
deleted file mode 100644
index 2e643dc3a971..000000000000
--- a/pkgs/by-name/hy/hydraAntLogger/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ant,
-  jdk,
-  stripJavaArchivesHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "hydra-ant-logger";
-  version = "2010.2";
-
-  src = fetchFromGitHub {
-    owner = "NixOS";
-    repo = "hydra-ant-logger";
-    rev = "dae3224f4ed42418d3492bdf5bee4f825819006f";
-    hash = "sha256-5oQ/jZfz7izTcYR+N801HYh4lH2MF54PCMnmA4CpRwc=";
-  };
-
-  nativeBuildInputs = [
-    ant
-    jdk
-    stripJavaArchivesHook
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    mkdir lib
-    ant
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 *.jar -t $out/share/java
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/NixOS/hydra-ant-logger";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..ad28e4924940 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -860,6 +860,7 @@ mapAliases {
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   hydra_unstable = throw "'hydra_unstable' has been renamed to/replaced by 'hydra'"; # Converted to throw 2025-10-27
+  hydraAntLogger = warnAlias "'hydraAntLogger' has been renamed to 'hydra-ant-logger'" hydra-ant-logger; # Added 2026-02-08
   i3-gaps = throw "'i3-gaps' has been renamed to/replaced by 'i3'"; # Converted to throw 2025-10-27
   i3lock-pixeled = throw "'i3lock-pixeled' has been unmaintained for several years now."; # Converted to throw 2026-01-24
   ibm-sw-tpm2 = throw "ibm-sw-tpm2 has been removed, as it was broken"; # Added 2025-08-25
