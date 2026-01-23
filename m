From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: remove unused patch file
Date: Fri, 23 Jan 2026 09:40:35 +0000
Message-ID: <482992.patch.0349363cb9eb@nixpkgs.nixlore.dev>
In-Reply-To: <482992@nixpkgs.nixlore.dev>
References: <482992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482992/commits/0349363cb9eb03668386082a8b3d3ddd52adaf52
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/npm-patches.nix | 23 ---------------------
 1 file changed, 23 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/npm-patches.nix

diff --git a/pkgs/development/web/nodejs/npm-patches.nix b/pkgs/development/web/nodejs/npm-patches.nix
deleted file mode 100644
index 28432f806dc6..000000000000
--- a/pkgs/development/web/nodejs/npm-patches.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ fetchpatch }:
-
-[
-  # Makes `npm pack` obey `--foreground-scripts`
-  (fetchpatch {
-    name = "libnpmpack-obey-foreground-scripts.patch";
-    url = "https://github.com/npm/cli/commit/e4e8ae20aef9e27e57282e87e8757d5b364abb39.patch";
-    hash = "sha256-NQ8CZBfRqAOMe0Ysg3cq1FiferWKTzXC1QXgzX+f8OU=";
-    stripLen = 2;
-    extraPrefix = "deps/npm/node_modules/";
-    includes = [ "deps/npm/node_modules/libnpmpack/lib/index.js" ];
-  })
-
-  # Makes `npm pack` obey `--ignore-scripts`
-  (fetchpatch {
-    name = "libnpmpack-obey-ignore-scripts.patch";
-    url = "https://github.com/npm/cli/commit/a990c3c9a0e67f0a8b6454213675e159fe49432d.patch";
-    hash = "sha256-eA5YST9RxMMjk5FCwEbl1HQUpXZuwWZkx5WC4yJium8=";
-    stripLen = 2;
-    extraPrefix = "deps/npm/node_modules/";
-    includes = [ "deps/npm/node_modules/libnpmpack/lib/index.js" ];
-  })
-]
