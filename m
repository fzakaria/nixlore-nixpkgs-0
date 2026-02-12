From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] twitter-bootstrap: rename from twitterBootstrap
Date: Thu, 12 Feb 2026 03:48:49 +0000
Message-ID: <489642.patch.46a250b0c9dd@nixpkgs.nixlore.dev>
In-Reply-To: <489642@nixpkgs.nixlore.dev>
References: <489642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489642/commits/46a250b0c9ddd8458e00a6f4b55dd0a900c0929e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream package is called 'bootstrap', however because
of the misinterpretable name nearly all other repos call it
'twitter-bootstrap' https://repology.org/project/bootstrap/versions
---
 pkgs/by-name/tw/twitter-bootstrap/package.nix | 17 +++++++++++++++++
 pkgs/by-name/tw/twitterBootstrap/package.nix  | 17 -----------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 18 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/tw/twitter-bootstrap/package.nix
 delete mode 100644 pkgs/by-name/tw/twitterBootstrap/package.nix

diff --git a/pkgs/by-name/tw/twitter-bootstrap/package.nix b/pkgs/by-name/tw/twitter-bootstrap/package.nix
new file mode 100644
index 000000000000..4408d539ed7b
--- /dev/null
+++ b/pkgs/by-name/tw/twitter-bootstrap/package.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  fetchzip,
+}:
+fetchzip (finalAttrs: {
+  pname = "twitter-bootstrap";
+  version = "5.3.8";
+
+  url = "https://github.com/twbs/bootstrap/releases/download/v${finalAttrs.version}/bootstrap-${finalAttrs.version}-dist.zip";
+  hash = "sha256-StRhHJIRGzguLlo0BGOAMy0PCCmMovzgU/5xZJgVrqQ=";
+
+  meta = {
+    description = "Front-end framework for faster and easier web development";
+    homepage = "https://getbootstrap.com/";
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/by-name/tw/twitterBootstrap/package.nix b/pkgs/by-name/tw/twitterBootstrap/package.nix
deleted file mode 100644
index 2736eac09470..000000000000
--- a/pkgs/by-name/tw/twitterBootstrap/package.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{
-  lib,
-  fetchzip,
-}:
-fetchzip (finalAttrs: {
-  pname = "bootstrap";
-  version = "5.3.8";
-
-  url = "https://github.com/twbs/bootstrap/releases/download/v${finalAttrs.version}/bootstrap-${finalAttrs.version}-dist.zip";
-  hash = "sha256-StRhHJIRGzguLlo0BGOAMy0PCCmMovzgU/5xZJgVrqQ=";
-
-  meta = {
-    description = "Front-end framework for faster and easier web development";
-    homepage = "https://getbootstrap.com/";
-    license = lib.licenses.mit;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..b08ddc737831 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1892,6 +1892,7 @@ mapAliases {
   trojita = throw "'trojita' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   trust-dns = throw "'trust-dns' has been renamed to/replaced by 'hickory-dns'"; # Converted to throw 2025-10-27
   tvbrowser-bin = throw "'tvbrowser-bin' has been renamed to/replaced by 'tvbrowser'"; # Converted to throw 2025-10-27
+  twitterBootstrap = warnAlias "'twitterBootstrap' has been renamed to 'twitter-bootstrap'"; # Added 2026-02-12
   typst-fmt = throw "'typst-fmt' has been renamed to/replaced by 'typstfmt'"; # Converted to throw 2025-10-27
   typstfmt = throw "'typstfmt' has been removed due to lack of upstream maintenance, consider using 'typstyle' instead"; # Added 2025-10-26
   uade123 = throw "'uade123' has been renamed to/replaced by 'uade'"; # Converted to throw 2025-10-27
