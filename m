From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] polaris{,-web}: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:11 +0000
Message-ID: <486114.patch.6d8153dc0370@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/6d8153dc0370f40aaf7887e274961c228c85fd09
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/po/polaris-web/package.nix | 39 ++++++++++++++
 pkgs/by-name/po/polaris/package.nix     | 69 +++++++++++++++++++++++++
 pkgs/servers/polaris/default.nix        | 69 -------------------------
 pkgs/servers/polaris/web.nix            | 39 --------------
 pkgs/top-level/all-packages.nix         |  4 --
 5 files changed, 108 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/po/polaris-web/package.nix
 create mode 100644 pkgs/by-name/po/polaris/package.nix
 delete mode 100644 pkgs/servers/polaris/default.nix
 delete mode 100644 pkgs/servers/polaris/web.nix

diff --git a/pkgs/by-name/po/polaris-web/package.nix b/pkgs/by-name/po/polaris-web/package.nix
new file mode 100644
index 000000000000..da681f9ae641
--- /dev/null
+++ b/pkgs/by-name/po/polaris-web/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "polaris-web";
+  version = "69";
+
+  src = fetchFromGitHub {
+    owner = "agersant";
+    repo = "polaris-web";
+    tag = "build-${finalAttrs.version}";
+    hash = "sha256-/UmAOunc/79DpZByUrzqNA7q7JNugEceKRZvyTGhtVQ=";
+  };
+
+  npmDepsHash = "sha256-c11CWJB76gX+Bxmqac3VxWjJxQVzYCaaf+pmQQpnOds=";
+
+  env.CYPRESS_INSTALL_BINARY = "0";
+
+  npmBuildScript = "production";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -a dist $out/share/polaris-web
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Web client for Polaris";
+    homepage = "https://github.com/agersant/polaris-web";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+})
diff --git a/pkgs/by-name/po/polaris/package.nix b/pkgs/by-name/po/polaris/package.nix
new file mode 100644
index 000000000000..a8d16f86bb9c
--- /dev/null
+++ b/pkgs/by-name/po/polaris/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  polaris-web,
+  nixosTests,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "polaris";
+  version = "0.14.3";
+
+  src = fetchFromGitHub {
+    owner = "agersant";
+    repo = "polaris";
+    tag = finalAttrs.version;
+    hash = "sha256-2GHYIlEzRS7KXahdrxMjyIcPCNw8gXJw5/4ZpB/zT3Y=";
+
+    # The polaris version upstream in Cargo.lock is "0.0.0".
+    # We're unable to simply patch it in the patch phase due to
+    # rustPlatform.buildRustPackage fetching dependencies before applying patches.
+    # If we patch it after fetching dependencies we get an error when
+    # validating consistency between the final build and the prefetched deps.
+    postFetch = ''
+      # 'substituteInPlace' does not support multiline replacements?
+      sed -i $out/Cargo.lock -z \
+        -e 's/\[\[package\]\]\nname = "polaris"\nversion = "0.0.0"/[[package]]\nname = "polaris"\nversion = "'"${finalAttrs.version}"'"/g'
+    '';
+  };
+
+  cargoHash = "sha256-bVXz/rSfkmdQlAa3B4zamZebpRBOkch6zNOFiyEQBbY=";
+
+  # Compile-time environment variables for where to find assets needed at runtime
+  env = {
+    POLARIS_WEB_DIR = "${polaris-web}/share/polaris-web";
+    POLARIS_SWAGGER_DIR = "${placeholder "out"}/share/polaris-swagger";
+  };
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -a docs/swagger $out/share/polaris-swagger
+  '';
+
+  preCheck = ''
+    # 'Err' value: Os { code: 24, kind: Uncategorized, message: "Too many open files" }
+    ulimit -n 4096
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.tests = nixosTests.polaris;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Self-host your music collection, and access it from any computer and mobile device";
+    longDescription = ''
+      Polaris is a FOSS music streaming application, designed to let you enjoy your music collection
+      from any computer or mobile device. Polaris works by streaming your music directly from your
+      own computer, without uploading it to a third-party. There are no  kind of premium version.
+      The only requirement is that your computer stays on while it streams your music!
+    '';
+    homepage = "https://github.com/agersant/polaris";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+    platforms = lib.platforms.unix;
+    mainProgram = "polaris";
+  };
+})
diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
deleted file mode 100644
index bd276dbc6dc6..000000000000
--- a/pkgs/servers/polaris/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  nix-update-script,
-  polaris-web,
-  nixosTests,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "polaris";
-  version = "0.14.3";
-
-  src = fetchFromGitHub {
-    owner = "agersant";
-    repo = "polaris";
-    rev = version;
-    hash = "sha256-2GHYIlEzRS7KXahdrxMjyIcPCNw8gXJw5/4ZpB/zT3Y=";
-
-    # The polaris version upstream in Cargo.lock is "0.0.0".
-    # We're unable to simply patch it in the patch phase due to
-    # rustPlatform.buildRustPackage fetching dependencies before applying patches.
-    # If we patch it after fetching dependencies we get an error when
-    # validating consistency between the final build and the prefetched deps.
-    postFetch = ''
-      # 'substituteInPlace' does not support multiline replacements?
-      sed -i $out/Cargo.lock -z \
-        -e 's/\[\[package\]\]\nname = "polaris"\nversion = "0.0.0"/[[package]]\nname = "polaris"\nversion = "'"${version}"'"/g'
-    '';
-  };
-
-  cargoHash = "sha256-bVXz/rSfkmdQlAa3B4zamZebpRBOkch6zNOFiyEQBbY=";
-
-  # Compile-time environment variables for where to find assets needed at runtime
-  env = {
-    POLARIS_WEB_DIR = "${polaris-web}/share/polaris-web";
-    POLARIS_SWAGGER_DIR = "${placeholder "out"}/share/polaris-swagger";
-  };
-
-  postInstall = ''
-    mkdir -p $out/share
-    cp -a docs/swagger $out/share/polaris-swagger
-  '';
-
-  preCheck = ''
-    # 'Err' value: Os { code: 24, kind: Uncategorized, message: "Too many open files" }
-    ulimit -n 4096
-  '';
-
-  __darwinAllowLocalNetworking = true;
-
-  passthru.tests = nixosTests.polaris;
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Self-host your music collection, and access it from any computer and mobile device";
-    longDescription = ''
-      Polaris is a FOSS music streaming application, designed to let you enjoy your music collection
-      from any computer or mobile device. Polaris works by streaming your music directly from your
-      own computer, without uploading it to a third-party. There are no  kind of premium version.
-      The only requirement is that your computer stays on while it streams your music!
-    '';
-    homepage = "https://github.com/agersant/polaris";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pbsds ];
-    platforms = lib.platforms.unix;
-    mainProgram = "polaris";
-  };
-}
diff --git a/pkgs/servers/polaris/web.nix b/pkgs/servers/polaris/web.nix
deleted file mode 100644
index 6e524bbe18e8..000000000000
--- a/pkgs/servers/polaris/web.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "polaris-web";
-  version = "69";
-
-  src = fetchFromGitHub {
-    owner = "agersant";
-    repo = "polaris-web";
-    rev = "build-${version}";
-    hash = "sha256-/UmAOunc/79DpZByUrzqNA7q7JNugEceKRZvyTGhtVQ=";
-  };
-
-  npmDepsHash = "sha256-c11CWJB76gX+Bxmqac3VxWjJxQVzYCaaf+pmQQpnOds=";
-
-  env.CYPRESS_INSTALL_BINARY = "0";
-
-  npmBuildScript = "production";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share
-    cp -a dist $out/share/polaris-web
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Web client for Polaris";
-    homepage = "https://github.com/agersant/polaris-web";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pbsds ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21a0fdf8a6ee..3071fcbae403 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3303,10 +3303,6 @@ with pkgs;
 
   po4a = perlPackages.Po4a;
 
-  polaris = callPackage ../servers/polaris { };
-
-  polaris-web = callPackage ../servers/polaris/web.nix { };
-
   proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix { };
 
   pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;
