From: "lillecarl" <git@lillecarl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibcLocales: keep glibc's license
Date: Fri, 04 Dec 2026 16:32:31 +0000
Message-ID: <597557.patch.61df47f57b88@nixpkgs.nixlore.dev>
In-Reply-To: <597557@nixpkgs.nixlore.dev>
References: <597557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597557/commits/61df47f57b881b5d8520156f8079ac1bf1ae5ea3
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.description inside overrideAttrs replaced glibc's whole meta, so
glibcLocales had no license. It now inherits glibc's. Only meta changes;
no rebuilds.
---
 pkgs/development/libraries/glibc/locales.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
index 9a812894dc40..cf57b5c79613 100644
--- a/pkgs/development/libraries/glibc/locales.nix
+++ b/pkgs/development/libraries/glibc/locales.nix
@@ -104,6 +104,9 @@
         export LOCALE_ARCHIVE=@out@/lib/locale/locale-archive
       '';
 
-      meta.description = "Locale information for the GNU C Library";
+      meta = {
+        description = "Locale information for the GNU C Library";
+        inherit (previousAttrs.meta) license;
+      };
     }
   )
