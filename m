From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple64-netplay-server: 2025.03.1 -> 1.0.39, renamed to gopher64-netplay-server
Date: Sat, 01 Aug 2026 19:22:51 +0000
Message-ID: <548174.patch.d88f1e8dd05f@nixpkgs.nixlore.dev>
In-Reply-To: <548174@nixpkgs.nixlore.dev>
References: <548174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548174/commits/d88f1e8dd05f928dffb3c502b7879687e3c6b1a2
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 .../go/gopher64-netplay-server/package.nix    | 29 +++++++++++++++++++
 .../si/simple64-netplay-server/package.nix    | 27 -----------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 30 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/go/gopher64-netplay-server/package.nix
 delete mode 100644 pkgs/by-name/si/simple64-netplay-server/package.nix

diff --git a/pkgs/by-name/go/gopher64-netplay-server/package.nix b/pkgs/by-name/go/gopher64-netplay-server/package.nix
new file mode 100644
index 000000000000..528f0bf3e6fb
--- /dev/null
+++ b/pkgs/by-name/go/gopher64-netplay-server/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gopher64-netplay-server";
+  version = "1.0.39";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gopher64";
+    repo = "gopher64-netplay-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LlCM1MO6cK8rOAyt93zXOuSo/iGbNWNh3Wj01lmAhQk=";
+  };
+
+  vendorHash = "sha256-abXUtF92o73lKXJdsbrQsTEo18HUc3CP23wrgTXwN84=";
+
+  meta = {
+    description = "Dedicated netplay server for gopher64, simple64 and RMG";
+    homepage = "https://github.com/gopher64/gopher64-netplay-server";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "gopher64-netplay-server";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+})
diff --git a/pkgs/by-name/si/simple64-netplay-server/package.nix b/pkgs/by-name/si/simple64-netplay-server/package.nix
deleted file mode 100644
index 9e985a8795b1..000000000000
--- a/pkgs/by-name/si/simple64-netplay-server/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "simple64-netplay-server";
-  version = "2025.03.1";
-
-  src = fetchFromGitHub {
-    owner = "simple64";
-    repo = "simple64-netplay-server";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-n+au4x6d50rZI5sH7B5jdlD6vXK65UM4TRAtzpPW6ws=";
-  };
-
-  vendorHash = "sha256-E7vuGoCxCvJ/2bGDTz2NShlDjZbrPdTwLDydxop7Nio=";
-
-  meta = {
-    description = "Dedicated server for simple64 netplay";
-    homepage = "https://github.com/simple64/simple64-netplay-server";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "simple64-netplay-server";
-    maintainers = with lib.maintainers; [ tomasajt ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8136fbc74b0d..d43d0c3420c9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2170,6 +2170,7 @@ mapAliases {
   signal-desktop-bin = throw "'signal-desktop-bin' has been replaced by 'signal-desktop' which is built from source"; # Added 2026-03-02
   signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
   silver-searcher = throw "'silver-searcher' has been removed as it has seen no development since 2020 and is stuck on the obsolete pcre library. Consider using 'silver-searcher-ng', which is a fork with support for PCRE2.";
+  simple64-netplay-server = gopher64-netplay-server; # Added 2026-08-01
   simpleBluez = warnAlias "'simpleBluez' has been renamed to 'simplebluez'" simplebluez; # Added 2026-02-18
   simpleDBus = warnAlias "'simpleDBus' has been renamed to 'simpledbus'" simpledbus; # Added 2026-02-12
   simplesamlphp = throw "'simplesamlphp' was removed because it was unmaintained in nixpkgs"; # Added 2025-10-17
