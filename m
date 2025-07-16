From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] ld-is-cc-hook: move to by-name
Date: Wed, 16 Jul 2025 20:24:31 +0000
Message-ID: <425903.patch.de979e89414d@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/de979e89414d428f49027bf7ef8ea97aae4dcd10
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/ld-is-cc-hook.sh | 5 -----
 pkgs/by-name/ld/ld-is-cc-hook/hook.sh           | 5 +++++
 pkgs/by-name/ld/ld-is-cc-hook/package.nix       | 3 +++
 pkgs/top-level/all-packages.nix                 | 4 ----
 4 files changed, 8 insertions(+), 9 deletions(-)
 delete mode 100644 pkgs/build-support/setup-hooks/ld-is-cc-hook.sh
 create mode 100644 pkgs/by-name/ld/ld-is-cc-hook/hook.sh
 create mode 100644 pkgs/by-name/ld/ld-is-cc-hook/package.nix

diff --git a/pkgs/build-support/setup-hooks/ld-is-cc-hook.sh b/pkgs/build-support/setup-hooks/ld-is-cc-hook.sh
deleted file mode 100644
index b53e184b0956..000000000000
--- a/pkgs/build-support/setup-hooks/ld-is-cc-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-ld-is-cc-hook() {
-    LD=$CC
-}
-
-preConfigureHooks+=(ld-is-cc-hook)
diff --git a/pkgs/by-name/ld/ld-is-cc-hook/hook.sh b/pkgs/by-name/ld/ld-is-cc-hook/hook.sh
new file mode 100644
index 000000000000..b53e184b0956
--- /dev/null
+++ b/pkgs/by-name/ld/ld-is-cc-hook/hook.sh
@@ -0,0 +1,5 @@
+ld-is-cc-hook() {
+    LD=$CC
+}
+
+preConfigureHooks+=(ld-is-cc-hook)
diff --git a/pkgs/by-name/ld/ld-is-cc-hook/package.nix b/pkgs/by-name/ld/ld-is-cc-hook/package.nix
new file mode 100644
index 000000000000..5c60d3c7d17f
--- /dev/null
+++ b/pkgs/by-name/ld/ld-is-cc-hook/package.nix
@@ -0,0 +1,3 @@
+{ makeSetupHook }:
+
+makeSetupHook { name = "ld-is-cc-hook"; } ./hook.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1777de8f5a69..5a51e7369d28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -667,10 +667,6 @@ with pkgs;
       inherit url;
     };
 
-  ld-is-cc-hook = makeSetupHook {
-    name = "ld-is-cc-hook";
-  } ../build-support/setup-hooks/ld-is-cc-hook.sh;
-
   copyDesktopItems = makeSetupHook {
     name = "copy-desktop-items-hook";
   } ../build-support/setup-hooks/copy-desktop-items.sh;
