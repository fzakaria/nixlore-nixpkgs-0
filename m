From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry-fetcher: vendor in libzip patch
Date: Wed, 17 Dec 2025 19:31:01 +0000
Message-ID: <471771.patch.3183e7b33fb8@nixpkgs.nixlore.dev>
In-Reply-To: <471771@nixpkgs.nixlore.dev>
References: <471771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471771/commits/3183e7b33fb88514770c624ad54b45e4cbeb14d6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working around a problem with the version provided in nixpkgs,
so we can ship the patch there. Fetching it from the yarn-berry sources
causes a libzip rebuild whenever we change yarn-berry-fetcher sources,
even if there's no changes in the libzip patch.
---
 pkgs/by-name/ya/yarn-berry/fetcher/default.nix    |  2 +-
 ...zip-revert-to-old-versionneeded-behavior.patch | 15 +++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ya/yarn-berry/fetcher/libzip-revert-to-old-versionneeded-behavior.patch

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/default.nix b/pkgs/by-name/ya/yarn-berry/fetcher/default.nix
index 20f249c75ba6..a9e3b920fe04 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/default.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/default.nix
@@ -52,7 +52,7 @@ let
         }).overrideAttrs
           (old: {
             patches = (old.patches or [ ]) ++ [
-              (final.yarn-berry-fetcher.src + "/libzip-revert-to-old-versionneeded-behavior.patch")
+              ./libzip-revert-to-old-versionneeded-behavior.patch
             ];
           });
     };
diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/libzip-revert-to-old-versionneeded-behavior.patch b/pkgs/by-name/ya/yarn-berry/fetcher/libzip-revert-to-old-versionneeded-behavior.patch
new file mode 100644
index 000000000000..116418b8b306
--- /dev/null
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/libzip-revert-to-old-versionneeded-behavior.patch
@@ -0,0 +1,15 @@
+diff --git a/lib/zip_dirent.c b/lib/zip_dirent.c
+index 7476ac0..b825609 100644
+--- a/lib/zip_dirent.c
++++ b/lib/zip_dirent.c
+@@ -1241,7 +1241,9 @@ bool _zip_dirent_apply_attributes(zip_dirent_t *de, zip_file_attributes_t *attri
+     }
+ 
+     if (attributes->valid & ZIP_FILE_ATTRIBUTES_VERSION_NEEDED) {
+-        version_needed = ZIP_MAX(version_needed, attributes->version_needed);
++	if (attributes->version_needed > de->version_needed) {
++	    de->version_needed = attributes->version_needed;
++	}
+     }
+ 
+     if (de->version_needed != version_needed) {
