From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nimdow: mark broken
Date: Sun, 25 Oct 2026 17:02:48 +0000
Message-ID: <578899.patch.058089b4def0@nixpkgs.nixlore.dev>
In-Reply-To: <578899@nixpkgs.nixlore.dev>
References: <578899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578899/commits/058089b4def0889c8411390bd252662b0a202291
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimdow/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nimdow/package.nix b/pkgs/by-name/ni/nimdow/package.nix
index 475a5b7061d0..4b9886ad67e2 100644
--- a/pkgs/by-name/ni/nimdow/package.nix
+++ b/pkgs/by-name/ni/nimdow/package.nix
@@ -41,13 +41,12 @@ buildNimPackage (finalAttrs: {
     };
   };
 
-  meta =
-
-    finalAttrs.src.meta // {
-      description = "Nim based tiling window manager";
-      platforms = lib.platforms.linux;
-      license = lib.licenses.gpl2;
-      maintainers = [ lib.maintainers.marcusramberg ];
-      mainProgram = "nimdow";
-    };
+  meta = finalAttrs.src.meta // {
+    broken = true; # requires pcre support, but nim only supports pcre v1
+    description = "Nim based tiling window manager";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.marcusramberg ];
+    mainProgram = "nimdow";
+  };
 })
