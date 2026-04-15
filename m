From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] cosmic-applets: drop upstream patch to bump version to 1.0.10
Date: Wed, 15 Apr 2026 14:41:10 +0000
Message-ID: <510317.patch.c62b7e77b8d1@nixpkgs.nixlore.dev>
In-Reply-To: <510317@nixpkgs.nixlore.dev>
References: <510317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510317/commits/c62b7e77b8d1fece7f757f9973ac10500044c59c
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dedup-cosmic-settings.patch               | 58 -------------------
 pkgs/by-name/co/cosmic-applets/package.nix    |  8 ---
 2 files changed, 66 deletions(-)
 delete mode 100644 pkgs/by-name/co/cosmic-applets/dedup-cosmic-settings.patch

diff --git a/pkgs/by-name/co/cosmic-applets/dedup-cosmic-settings.patch b/pkgs/by-name/co/cosmic-applets/dedup-cosmic-settings.patch
deleted file mode 100644
index 19d4a331724e..000000000000
--- a/pkgs/by-name/co/cosmic-applets/dedup-cosmic-settings.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 7c10e63a..052a5852 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -1658,7 +1658,7 @@ dependencies = [
- [[package]]
- name = "cosmic-settings-a11y-manager-subscription"
- version = "1.0.2"
--source = "git+https://github.com/pop-os/cosmic-settings#55b502dff39bf4be056c23888aaad185f9227eb2"
-+source = "git+https://github.com/pop-os/cosmic-settings#b46a55d4237f1fd6e1bacc852ceb053e6a26c2fe"
- dependencies = [
-  "cosmic-protocols",
-  "iced_futures",
-@@ -1672,7 +1672,7 @@ dependencies = [
- [[package]]
- name = "cosmic-settings-accessibility-subscription"
- version = "1.0.2"
--source = "git+https://github.com/pop-os/cosmic-settings#55b502dff39bf4be056c23888aaad185f9227eb2"
-+source = "git+https://github.com/pop-os/cosmic-settings#b46a55d4237f1fd6e1bacc852ceb053e6a26c2fe"
- dependencies = [
-  "cosmic-dbus-a11y",
-  "futures",
-@@ -1685,7 +1685,7 @@ dependencies = [
- [[package]]
- name = "cosmic-settings-airplane-mode-subscription"
- version = "1.0.2"
--source = "git+https://github.com/pop-os/cosmic-settings#55b502dff39bf4be056c23888aaad185f9227eb2"
-+source = "git+https://github.com/pop-os/cosmic-settings#b46a55d4237f1fd6e1bacc852ceb053e6a26c2fe"
- dependencies = [
-  "futures",
-  "iced_futures",
-@@ -1718,7 +1718,7 @@ dependencies = [
- [[package]]
- name = "cosmic-settings-daemon-subscription"
- version = "1.0.2"
--source = "git+https://github.com/pop-os/cosmic-settings#55b502dff39bf4be056c23888aaad185f9227eb2"
-+source = "git+https://github.com/pop-os/cosmic-settings#b46a55d4237f1fd6e1bacc852ceb053e6a26c2fe"
- dependencies = [
-  "futures",
-  "iced_futures",
-@@ -1731,7 +1731,7 @@ dependencies = [
- [[package]]
- name = "cosmic-settings-network-manager-subscription"
- version = "1.0.2"
--source = "git+https://github.com/pop-os/cosmic-settings#55b502dff39bf4be056c23888aaad185f9227eb2"
-+source = "git+https://github.com/pop-os/cosmic-settings#b46a55d4237f1fd6e1bacc852ceb053e6a26c2fe"
- dependencies = [
-  "bitflags 2.10.0",
-  "cosmic-dbus-networkmanager",
-@@ -1765,7 +1765,7 @@ dependencies = [
- [[package]]
- name = "cosmic-settings-upower-subscription"
- version = "1.0.2"
--source = "git+https://github.com/pop-os/cosmic-settings#55b502dff39bf4be056c23888aaad185f9227eb2"
-+source = "git+https://github.com/pop-os/cosmic-settings#b46a55d4237f1fd6e1bacc852ceb053e6a26c2fe"
- dependencies = [
-  "futures",
-  "iced_futures",
diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
index d0b070b50a11..79a160814d75 100644
--- a/pkgs/by-name/co/cosmic-applets/package.nix
+++ b/pkgs/by-name/co/cosmic-applets/package.nix
@@ -30,14 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-x2FHzgbxxHJEYlCK0bi5j7WdAqAlcocLYW20y2ionBc=";
   };
 
-  cargoPatches = [
-    # The lockfile references two different revisions of the same internal repository cosmic-settings,
-    # which likely is unintentional and currently causing issues with fetchCargoVendor.
-    # Upstream already resolved this because of a general dependency update, so this can be removed on the
-    # next update.
-    ./dedup-cosmic-settings.patch
-  ];
-
   cargoHash = "sha256-R9d7slLid3x7NYXkMfcRRa4zY8/RxW+QLMZGsvHdfCw=";
 
   nativeBuildInputs = [
