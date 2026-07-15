From: "Salva" <salva.hg01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] cosmic-applets: 1.2.0 -> 1.3.0
Date: Wed, 15 Jul 2026 04:12:41 +0000
Message-ID: <542063.patch.b5fd6da833e7@nixpkgs.nixlore.dev>
In-Reply-To: <542063@nixpkgs.nixlore.dev>
References: <542063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542063/commits/b5fd6da833e77eeebc7dca707169a14fa16e556a
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dedup-cosmic-settings-daemon.patch              | 13 -------------
 pkgs/by-name/co/cosmic-applets/package.nix          | 12 +++---------
 2 files changed, 3 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/co/cosmic-applets/dedup-cosmic-settings-daemon.patch

diff --git a/pkgs/by-name/co/cosmic-applets/dedup-cosmic-settings-daemon.patch b/pkgs/by-name/co/cosmic-applets/dedup-cosmic-settings-daemon.patch
deleted file mode 100644
index d800685e4c23..000000000000
--- a/pkgs/by-name/co/cosmic-applets/dedup-cosmic-settings-daemon.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index bdd37740..c1adcfad 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -1514,7 +1514,7 @@ dependencies = [
- [[package]]
- name = "cosmic-settings-config"
- version = "0.1.0"
--source = "git+https://github.com/pop-os/cosmic-settings-daemon#fa82bdf9fe7b5f5bd6008f32f393efd5e7a71c47"
-+source = "git+https://github.com/pop-os/cosmic-settings-daemon#e7936f0d4f01c8c5a436908c7ee9f6ad43e6a7d8"
- dependencies = [
-  "cosmic-config",
-  "ron 0.11.0",
diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
index 097703ec410f..e8679df43189 100644
--- a/pkgs/by-name/co/cosmic-applets/package.nix
+++ b/pkgs/by-name/co/cosmic-applets/package.nix
@@ -20,23 +20,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-applets";
-  version = "1.2.0";
+  version = "1.3.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-applets";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-tygAgaafoU0CnTzKPb00uVaYTieCJ4uNjux3AYyYtXQ=";
+    hash = "sha256-rSoXVMqVYwgPUew09NKemD/EzgyBd0lcqJ/uV+scVFo=";
   };
 
-  cargoPatches = [
-    # A different reference to the `cosmic-settings-daemon` crate was added
-    # Remove this patch once upstream fixes their lockfile.
-    ./dedup-cosmic-settings-daemon.patch
-  ];
-
-  cargoHash = "sha256-81BFu13QmqOq43iN+ORQuktisEFYRrK+wd6diFfSufs=";
+  cargoHash = "sha256-xgpsIynrVcN62IQ++ABZqqbP0ak86eQYTc1SCSxy2l4=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
