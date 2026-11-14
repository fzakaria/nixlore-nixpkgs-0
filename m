From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerrit_3_15: init at 3.15.0
Date: Sat, 14 Nov 2026 07:25:49 +0000
Message-ID: <587999.patch.05b7a78a936a@nixpkgs.nixlore.dev>
In-Reply-To: <587999@nixpkgs.nixlore.dev>
References: <587999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587999/commits/05b7a78a936ab837464540752f26de5219354689
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Init Gerrit 3.15 and also make sure that Java 25 is selected if version
3.15 or newer is used.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 6 +++++-
 pkgs/by-name/ge/gerrit/3_15.nix            | 6 ++++++
 pkgs/by-name/ge/gerrit/package.nix         | 2 +-
 pkgs/top-level/all-packages.nix            | 2 ++
 4 files changed, 14 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ge/gerrit/3_15.nix

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index 8295eb03bfc7..40b117ed576a 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -66,7 +66,11 @@ in
 
       package = lib.mkPackageOption pkgs "gerrit" { };
 
-      jvmPackage = lib.mkPackageOption pkgs "jdk21_headless" { };
+      jvmPackage =
+        if (lib.versionAtLeast cfg.package.version "3.15.0") then
+          lib.mkPackageOption pkgs "jdk25_headless" { }
+        else
+          lib.mkPackageOption pkgs "jdk21_headless" { };
 
       jvmOpts = lib.mkOption {
         type = lib.types.listOf lib.types.str;
diff --git a/pkgs/by-name/ge/gerrit/3_15.nix b/pkgs/by-name/ge/gerrit/3_15.nix
new file mode 100644
index 000000000000..4832bf186b8e
--- /dev/null
+++ b/pkgs/by-name/ge/gerrit/3_15.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+callPackage ./generic.nix {
+  version = "3.15.0";
+  hash = "sha256-DM6Lm0/qwfT32Uwf8kl9tDKKXsqia9A/UyyVNzGrm5w=";
+}
diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index 011b6d0b64d3..5e33b9513502 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -1,3 +1,3 @@
 { callPackage }:
 
-callPackage ./3_14.nix { }
+callPackage ./3_15.nix { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a74534c82e4a..d2561d021e78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1050,6 +1050,8 @@ with pkgs;
 
   gerrit_3_14 = callPackage ../by-name/ge/gerrit/3_14.nix { };
 
+  gerrit_3_15 = callPackage ../by-name/ge/gerrit/3_15.nix { };
+
   github-cli = gh;
 
   git-credential-aol = callPackage ../by-name/gi/git-credential-email/git-credential-aol { };
