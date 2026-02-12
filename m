From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhttp: rename from rHttp, enable strictDeps and structuredAttrs
Date: Thu, 12 Feb 2026 04:17:52 +0000
Message-ID: <489661.patch.cccaf100f95a@nixpkgs.nixlore.dev>
In-Reply-To: <489661@nixpkgs.nixlore.dev>
References: <489661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489661/commits/cccaf100f95a6d143308d759f0435e942feec34f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename to lowercase to fit package naming conventions
---
 pkgs/by-name/rh/rHttp/package.nix | 26 --------------------------
 pkgs/by-name/rh/rhttp/package.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix        |  1 +
 3 files changed, 30 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/rh/rHttp/package.nix
 create mode 100644 pkgs/by-name/rh/rhttp/package.nix

diff --git a/pkgs/by-name/rh/rHttp/package.nix b/pkgs/by-name/rh/rHttp/package.nix
deleted file mode 100644
index 71b4e9c3e46b..000000000000
--- a/pkgs/by-name/rh/rHttp/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-buildGoModule {
-  pname = "rHttp";
-  version = "0-unstable-2024-04-28";
-
-  src = fetchFromGitHub {
-    owner = "1buran";
-    repo = "rHttp";
-    rev = "9b7da3a0f7c2e35c9d326e7920ded15f806f8113";
-    hash = "sha256-KrMkTp4J5yMiEca4A08u8fmTEFId58KM5bSv+75x49s=";
-  };
-
-  vendorHash = "sha256-NR1q44IUSME+x1EOcnXXRoIXw8Av0uH7iXhD+cdd99I=";
-
-  meta = {
-    description = "Go REPL for HTTP";
-    homepage = "https://github.com/1buran/rHttp";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
-    mainProgram = "rhttp";
-  };
-}
diff --git a/pkgs/by-name/rh/rhttp/package.nix b/pkgs/by-name/rh/rhttp/package.nix
new file mode 100644
index 000000000000..d433cc931fb0
--- /dev/null
+++ b/pkgs/by-name/rh/rhttp/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule {
+  pname = "rhttp";
+  version = "0-unstable-2024-04-28";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "1buran";
+    repo = "rHttp";
+    rev = "9b7da3a0f7c2e35c9d326e7920ded15f806f8113";
+    hash = "sha256-KrMkTp4J5yMiEca4A08u8fmTEFId58KM5bSv+75x49s=";
+  };
+
+  vendorHash = "sha256-NR1q44IUSME+x1EOcnXXRoIXw8Av0uH7iXhD+cdd99I=";
+
+  meta = {
+    description = "Go REPL for HTTP";
+    homepage = "https://github.com/1buran/rHttp";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    mainProgram = "rhttp";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 09eb7d582112..7ff0fbeb9c6c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1966,6 +1966,7 @@ mapAliases {
   retroarchFull = throw "'retroarchFull' has been renamed to/replaced by 'retroarch-full'"; # Converted to throw 2025-10-27
   retroshare06 = throw "'retroshare06' has been renamed to/replaced by 'retroshare'"; # Converted to throw 2025-10-27
   rewind-ai = throw "'rewind-ai' has been removed due to lack of of maintenance upstream"; # Added 2025-08-03
+  rHttp = rhttp; # Added 2026-07-05
   rigsofrods = throw "'rigsofrods' has been renamed to/replaced by 'rigsofrods-bin'"; # Converted to throw 2025-10-27
   rili = throw "'rili' has been dropped in favor of its maintained fork 'li-ri'"; # Added 2026-01-03
   rke2_1_29 = throw "'rke2_1_29' has been removed from nixpkgs as it has reached end of life"; # Added 2025-05-05
