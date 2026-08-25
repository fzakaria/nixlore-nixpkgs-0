From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss_{3,4}: fix eval on unsupported systems
Date: Tue, 25 Aug 2026 21:53:01 +0000
Message-ID: <556546.patch.94c292471516@nixpkgs.nixlore.dev>
In-Reply-To: <556546@nixpkgs.nixlore.dev>
References: <556546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556546/commits/94c29247151609dc4f8d62c763b501ce543aeb14
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_3/package.nix | 7 ++++++-
 pkgs/by-name/ta/tailwindcss_4/package.nix | 6 +++++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_3/package.nix b/pkgs/by-name/ta/tailwindcss_3/package.nix
index 4a427a63e1e9..28eec7c5072e 100644
--- a/pkgs/by-name/ta/tailwindcss_3/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_3/package.nix
@@ -60,6 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     maintainers = [ lib.maintainers.adamcstephens ];
     mainProgram = "tailwindcss";
-    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "armv7l-linux"
+      "x86_64-linux"
+    ];
   };
 })
diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index 981043a04280..7dd83e10ac67 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -72,6 +72,10 @@ stdenv.mkDerivation {
       adamcstephens
     ];
     mainProgram = "tailwindcss";
-    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 }
