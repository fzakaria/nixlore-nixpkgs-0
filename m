From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-snippets: refactor and rename from bashSnippets
Date: Sun, 08 Feb 2026 14:25:39 +0000
Message-ID: <488349.patch.92223bf34afa@nixpkgs.nixlore.dev>
In-Reply-To: <488349@nixpkgs.nixlore.dev>
References: <488349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488349/commits/92223bf34afaf49b5e5a4b318795533ef8e083fe
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo name is Bash-Snippets,
so the package name is the lowercase of that.
---
 pkgs/by-name/ba/bash-snippets/package.nix | 60 ++++++++++++++++++++++
 pkgs/by-name/ba/bashSnippets/package.nix  | 61 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/ba/bash-snippets/package.nix
 delete mode 100644 pkgs/by-name/ba/bashSnippets/package.nix

diff --git a/pkgs/by-name/ba/bash-snippets/package.nix b/pkgs/by-name/ba/bash-snippets/package.nix
new file mode 100644
index 000000000000..4c6795f5c4b0
--- /dev/null
+++ b/pkgs/by-name/ba/bash-snippets/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  curl,
+  python3,
+  bind,
+  iproute2,
+  bc,
+  gitMinimal,
+}:
+let
+  deps = lib.makeBinPath [
+    curl
+    python3
+    bind.dnsutils
+    iproute2
+    bc
+    gitMinimal
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bash-snippets";
+  version = "1.23.0";
+
+  src = fetchFromGitHub {
+    owner = "alexanderepstein";
+    repo = "Bash-Snippets";
+    rev = "v${finalAttrs.version}";
+    sha256 = "044nxgd3ic2qr6hgq5nymn3dyf5i4s8mv5z4az6jvwlrjnvbg8cp";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    patchShebangs install.sh
+    substituteInPlace install.sh --replace /usr/local "$out"
+  '';
+
+  strictDeps = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p "$out"/bin "$out"/share/man/man1
+    ./install.sh all
+    for file in "$out"/bin/*; do
+      wrapProgram "$file" --prefix PATH : "${deps}"
+    done
+  '';
+
+  meta = {
+    description = "Collection of small bash scripts for heavy terminal users";
+    homepage = "https://github.com/alexanderepstein/Bash-Snippets";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ba/bashSnippets/package.nix b/pkgs/by-name/ba/bashSnippets/package.nix
deleted file mode 100644
index 577a479e5e94..000000000000
--- a/pkgs/by-name/ba/bashSnippets/package.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  curl,
-  python3,
-  bind,
-  iproute2,
-  bc,
-  gitMinimal,
-}:
-let
-  version = "1.23.0";
-  deps = lib.makeBinPath [
-    curl
-    python3
-    bind.dnsutils
-    iproute2
-    bc
-    gitMinimal
-  ];
-in
-stdenv.mkDerivation {
-  pname = "bashSnippets";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "alexanderepstein";
-    repo = "Bash-Snippets";
-    rev = "v${version}";
-    sha256 = "044nxgd3ic2qr6hgq5nymn3dyf5i4s8mv5z4az6jvwlrjnvbg8cp";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postPatch = ''
-    patchShebangs install.sh
-    substituteInPlace install.sh --replace /usr/local "$out"
-  '';
-
-  strictDeps = true;
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p "$out"/bin "$out"/share/man/man1
-    ./install.sh all
-    for file in "$out"/bin/*; do
-      wrapProgram "$file" --prefix PATH : "${deps}"
-    done
-  '';
-
-  meta = {
-    description = "Collection of small bash scripts for heavy terminal users";
-    homepage = "https://github.com/alexanderepstein/Bash-Snippets";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..9374598a1ecb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -350,6 +350,7 @@ mapAliases {
   barrier = throw "'barrier' has been removed as it is unmaintained. Consider 'deskflow' or 'input-leap' instead."; # Added 2025-09-29
   base16-builder = throw "'base16-builder' has been removed due to being unmaintained"; # Added 2025-06-03
   baserow = throw "baserow has been removed, due to lack of maintenance"; # Added 2025-08-02
+  bashSnippets = warnAlias "'bashSnippets' has been renamed to 'bash-snippets'" bash-snippets; # Added 2026-02-08
   bazel_5 = throw "bazel_5 has been removed as it is EOL"; # Added 2025-08-09
   bazel_6 = throw "bazel_6 has been removed as it will be EOL by the release of Nixpkgs 25.11"; # Added 2025-08-19
   bc-decaf = throw "'bc-decaf' has been moved to 'linphonePackages.bc-decaf'"; # Added 2025-09-20
