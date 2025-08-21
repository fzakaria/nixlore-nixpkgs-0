From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] nix-index: move to by-name
Date: Thu, 21 Aug 2025 08:34:19 +0000
Message-ID: <435514.patch.6b1428a02c31@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/6b1428a02c31b5437454e7496fcf287cacc9c051
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nix-index-unwrapped/package.nix        | 51 +++++++++++++++++++
 pkgs/by-name/ni/nix-index/package.nix         | 20 ++++++++
 .../package-management/nix-index/default.nix  | 51 -------------------
 .../package-management/nix-index/wrapper.nix  | 20 --------
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 71 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-index-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ni/nix-index/package.nix
 delete mode 100644 pkgs/tools/package-management/nix-index/default.nix
 delete mode 100644 pkgs/tools/package-management/nix-index/wrapper.nix

diff --git a/pkgs/by-name/ni/nix-index-unwrapped/package.nix b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
new file mode 100644
index 000000000000..36aba06ad9e3
--- /dev/null
+++ b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  curl,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nix-index";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nix-index";
+    rev = "v${version}";
+    hash = "sha256-kOVmgST/D3zNOcGVu1ReuPuVrUx41iRK4rs59lqYX74=";
+  };
+
+  cargoHash = "sha256-0yrTPrxN/4TOALqpQ5GW7LXKisc8msx3DvEpg8uO+IQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    openssl
+    curl
+    sqlite
+  ];
+
+  postInstall = ''
+    substituteInPlace command-not-found.sh \
+      --subst-var out
+    install -Dm555 command-not-found.sh -t $out/etc/profile.d
+    substituteInPlace command-not-found.nu \
+      --subst-var out
+    install -Dm555 command-not-found.nu -t $out/etc/profile.d
+  '';
+
+  meta = with lib; {
+    description = "Files database for nixpkgs";
+    homepage = "https://github.com/nix-community/nix-index";
+    changelog = "https://github.com/nix-community/nix-index/blob/${src.rev}/CHANGELOG.md";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [
+      bennofs
+      figsoda
+      ncfavier
+    ];
+  };
+}
diff --git a/pkgs/by-name/ni/nix-index/package.nix b/pkgs/by-name/ni/nix-index/package.nix
new file mode 100644
index 000000000000..075d3fb8fb3b
--- /dev/null
+++ b/pkgs/by-name/ni/nix-index/package.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  symlinkJoin,
+  nix-index-unwrapped,
+  makeWrapper,
+  nix,
+}:
+
+symlinkJoin {
+  inherit (nix-index-unwrapped) name meta;
+
+  paths = [ nix-index-unwrapped ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    wrapProgram $out/bin/nix-index \
+      --prefix PATH : ${lib.makeBinPath [ nix ]}
+  '';
+}
diff --git a/pkgs/tools/package-management/nix-index/default.nix b/pkgs/tools/package-management/nix-index/default.nix
deleted file mode 100644
index 36aba06ad9e3..000000000000
--- a/pkgs/tools/package-management/nix-index/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  openssl,
-  curl,
-  sqlite,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "nix-index";
-  version = "0.1.9";
-
-  src = fetchFromGitHub {
-    owner = "nix-community";
-    repo = "nix-index";
-    rev = "v${version}";
-    hash = "sha256-kOVmgST/D3zNOcGVu1ReuPuVrUx41iRK4rs59lqYX74=";
-  };
-
-  cargoHash = "sha256-0yrTPrxN/4TOALqpQ5GW7LXKisc8msx3DvEpg8uO+IQ=";
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openssl
-    curl
-    sqlite
-  ];
-
-  postInstall = ''
-    substituteInPlace command-not-found.sh \
-      --subst-var out
-    install -Dm555 command-not-found.sh -t $out/etc/profile.d
-    substituteInPlace command-not-found.nu \
-      --subst-var out
-    install -Dm555 command-not-found.nu -t $out/etc/profile.d
-  '';
-
-  meta = with lib; {
-    description = "Files database for nixpkgs";
-    homepage = "https://github.com/nix-community/nix-index";
-    changelog = "https://github.com/nix-community/nix-index/blob/${src.rev}/CHANGELOG.md";
-    license = with licenses; [ bsd3 ];
-    maintainers = with maintainers; [
-      bennofs
-      figsoda
-      ncfavier
-    ];
-  };
-}
diff --git a/pkgs/tools/package-management/nix-index/wrapper.nix b/pkgs/tools/package-management/nix-index/wrapper.nix
deleted file mode 100644
index 075d3fb8fb3b..000000000000
--- a/pkgs/tools/package-management/nix-index/wrapper.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  lib,
-  symlinkJoin,
-  nix-index-unwrapped,
-  makeWrapper,
-  nix,
-}:
-
-symlinkJoin {
-  inherit (nix-index-unwrapped) name meta;
-
-  paths = [ nix-index-unwrapped ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    wrapProgram $out/bin/nix-index \
-      --prefix PATH : ${lib.makeBinPath [ nix ]}
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79dd5ea3f44f..52acd4dfae46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15598,9 +15598,6 @@ with pkgs;
   nix-info = callPackage ../tools/nix/info { };
   nix-info-tested = nix-info.override { doCheck = true; };
 
-  nix-index-unwrapped = callPackage ../tools/package-management/nix-index { };
-  nix-index = callPackage ../tools/package-management/nix-index/wrapper.nix { };
-
   nix-linter = haskell.lib.compose.justStaticExecutables (haskellPackages.nix-linter);
 
   nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
