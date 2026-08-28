From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typesense: fix eval on unsupported systems
Date: Fri, 28 Aug 2026 09:10:12 +0000
Message-ID: <557318.patch.c5c02b428a8a@nixpkgs.nixlore.dev>
In-Reply-To: <557318@nixpkgs.nixlore.dev>
References: <557318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557318/commits/c5c02b428a8a2c5d279e94cc7bbc76c734a6fb95
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typesense/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typesense/package.nix b/pkgs/by-name/ty/typesense/package.nix
index 67853b965009..60d59aa4f922 100644
--- a/pkgs/by-name/ty/typesense/package.nix
+++ b/pkgs/by-name/ty/typesense/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
     #     This is where I stopped trying for now.
     # XXX: retry once typesense has officially released their bazel based build.
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.attrNames sources.platforms;
     maintainers = with lib.maintainers; [ oddlama ];
   };
 }
