From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] et-book: add homepage & rename from etBook
Date: Sun, 08 Feb 2026 12:03:04 +0000
Message-ID: <488303.patch.10baa237d978@nixpkgs.nixlore.dev>
In-Reply-To: <488303@nixpkgs.nixlore.dev>
References: <488303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488303/commits/10baa237d9787da0c231e80e411c94231aa06fc9
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream package name is et-book...
---
 pkgs/by-name/et/et-book/package.nix | 34 +++++++++++++++++++++++++++++
 pkgs/by-name/et/etBook/package.nix  | 33 ----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 35 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/et/et-book/package.nix
 delete mode 100644 pkgs/by-name/et/etBook/package.nix

diff --git a/pkgs/by-name/et/et-book/package.nix b/pkgs/by-name/et/et-book/package.nix
new file mode 100644
index 000000000000..a25b27d5c6a9
--- /dev/null
+++ b/pkgs/by-name/et/et-book/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "et-book";
+  version = "0-unstable-2015-10-05";
+
+  src = fetchFromGitHub {
+    owner = "edwardtufte";
+    repo = "et-book";
+    rev = "7e8f02dadcc23ba42b491b39e5bdf16e7b383031";
+    hash = "sha256-B6ryC9ibNop08TJC/w9LSHHwqV/81EezXsTUJFq8xpo=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp -t $out/share/fonts/truetype source/4-ttf/*.ttf
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Typeface used in Edward Tufte’s books";
+    homepage = "https://edwardtufte.github.io/et-book/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jethro ];
+  };
+}
diff --git a/pkgs/by-name/et/etBook/package.nix b/pkgs/by-name/et/etBook/package.nix
deleted file mode 100644
index b76b8ae1b210..000000000000
--- a/pkgs/by-name/et/etBook/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "et-book";
-  version = "0-unstable-2015-10-05";
-
-  src = fetchFromGitHub {
-    owner = "edwardtufte";
-    repo = "et-book";
-    rev = "7e8f02dadcc23ba42b491b39e5bdf16e7b383031";
-    hash = "sha256-B6ryC9ibNop08TJC/w9LSHHwqV/81EezXsTUJFq8xpo=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    cp -t $out/share/fonts/truetype source/4-ttf/*.ttf
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Typeface used in Edward Tufte’s books";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ jethro ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..1edba5f9ae9b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -623,6 +623,7 @@ mapAliases {
   eris-go = throw "'eris-go' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   eriscmd = throw "'eriscmd' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
   erlang-ls = throw "'erlang-ls' has been removed as it has been archived upstream. Consider using 'erlang-language-platform' instead"; # Added 2025-10-02
+  etBook = warnAlias "'etBook' has been renamed to 'et-book'" et-book; # Added 2026-02-08
   ethercalc = throw "'ethercalc' has been removed from nixpkgs as the project was old, unmaintained, and could not be packaged well in nixpkgs"; # Added 2025-11-28
   ethersync = warnAlias "'ethersync' has been renamed to 'teamtype'" teamtype; # Added 2025-10-31
   evolve-core = throw "'evolve-core' has been removed, as it hindered the removal of flutter329"; # Added 2026-01-25
