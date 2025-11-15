From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gnomeExtensions.gsconnect: fix GIRepository `prepend_search_path` call
Date: Sat, 15 Nov 2025 01:31:42 +0000
Message-ID: <461784.patch.d6c615f935be@nixpkgs.nixlore.dev>
In-Reply-To: <461784@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784/commits/d6c615f935be48f0774f51aa932056feac085f1f
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch b/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
index 2ab8f86cf672..cef649450e6f 100644
--- a/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
+++ b/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch
@@ -18,7 +18,7 @@ index 00000000..d009dfd9
 +++ b/src/__nix-prepend-search-paths.js
 @@ -0,0 +1,2 @@
 +import GIRepository from 'gi://GIRepository';
-+'@typelibPath@'.split(':').forEach(path => GIRepository.Repository.prepend_search_path(path));
++'@typelibPath@'.split(':').forEach(path => GIRepository.Repository.dup_default().prepend_search_path(path));
 diff --git a/src/extension.js b/src/extension.js
 index 53ecd5fc..78782357 100644
 --- a/src/extension.js
