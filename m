From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] rocksdb_10_10: init at 10.10.1
Date: Tue, 30 Jun 2026 15:41:13 +0000
Message-ID: <537105.patch.3185495d0c01@nixpkgs.nixlore.dev>
In-Reply-To: <537105@nixpkgs.nixlore.dev>
References: <537105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537105/commits/3185495d0c01bf26cb1db2d8e09e7c5465bc7716
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add alias for rocksdb_10_10
* remove unused rocksdb_* package entries (rocksdb_6_23, rocksdb_7_10,
  rocksdb_8_11)
* add `throws` for removed rocksdb packages

Related to: #536878
---
 pkgs/top-level/aliases.nix      |  3 +++
 pkgs/top-level/all-packages.nix | 34 ++++++---------------------------
 2 files changed, 9 insertions(+), 28 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cdab56d218b2..d4271d7de3bc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1973,6 +1973,9 @@ mapAliases {
   rl_json = throw "'rl_json' has been renamed to/replaced by 'tclPackages.rl_json'"; # Converted to throw 2025-10-27
   rockbox_utility = throw "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'"; # Converted to throw 2025-10-27
   rockcraft = throw "rockcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
+  rocksdb_6_23 = throw "rocksdb_6_23 has been removed from nixpkgs, use `rocksdb` or build this version from source"; # Added 2026-06-30
+  rocksdb_7_10 = throw "rocksdb_7_10 has been removed from nixpkgs, use `rocksdb` or build this version from source"; # Added 2026-06-30
+  rocksdb_8_11 = throw "rocksdb_8_11 has been removed from nixpkgs, use `rocksdb` or build this version from source"; # Added 2026-06-30
   rofi-emoji-wayland = throw "'rofi-emoji-wayland' has been merged into `rofi-emoji as 'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
   rofi-wayland = throw "'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
   rofi-wayland-unwrapped = throw "'rofi-wayland-unwrapped' has been merged into 'rofi-unwrapped'"; # Added 2025-09-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4e48cfb7c1c..36041e685a75 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6660,25 +6660,25 @@ with pkgs;
 
   reposilitePlugins = recurseIntoAttrs (callPackage ../by-name/re/reposilite/plugins.nix { });
 
-  rocksdb_9_10 = rocksdb.overrideAttrs rec {
+  rocksdb_10_10 = rocksdb.overrideAttrs rec {
     pname = "rocksdb";
-    version = "9.10.0";
+    version = "10.10.1";
     src = fetchFromGitHub {
       owner = "facebook";
       repo = pname;
       rev = "v${version}";
-      hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
+      hash = "sha256-gszW+YY8ZZ7cRVCIXuahGopqqswNRnagZLUYYmRxzGY=";
     };
   };
 
-  rocksdb_8_11 = rocksdb.overrideAttrs rec {
+  rocksdb_9_10 = rocksdb.overrideAttrs rec {
     pname = "rocksdb";
-    version = "8.11.4";
+    version = "9.10.0";
     src = fetchFromGitHub {
       owner = "facebook";
       repo = pname;
       rev = "v${version}";
-      hash = "sha256-ZrU7G3xeimF3H2LRGBDHOq936u5pH/3nGecM4XEoWc8=";
+      hash = "sha256-G+DlQwEUyd7JOCjS1Hg1cKWmA/qAiK8UpUIKcP+riGQ=";
     };
   };
 
@@ -6693,28 +6693,6 @@ with pkgs;
     };
   };
 
-  rocksdb_7_10 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "7.10.2";
-    src = fetchFromGitHub {
-      owner = "facebook";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-U2ReSrJwjAXUdRmwixC0DQXht/h/6rV8SOf5e2NozIs=";
-    };
-  };
-
-  rocksdb_6_23 = rocksdb.overrideAttrs rec {
-    pname = "rocksdb";
-    version = "6.23.3";
-    src = fetchFromGitHub {
-      owner = "facebook";
-      repo = pname;
-      rev = "v${version}";
-      hash = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
-    };
-  };
-
   SDL = sdl12-compat;
   SDL2 = sdl2-compat;
 
