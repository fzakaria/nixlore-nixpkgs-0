From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] prefetch-npm-deps: clarify backwards compatibility comment
Date: Sat, 13 Dec 2025 18:30:03 +0000
Message-ID: <470517.patch.40f1b80ac713@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517/commits/40f1b80ac713e6f09df5aafc386525c15769c0c1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs b/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs
index 19f330768f44..648a9ae1a828 100644
--- a/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs
+++ b/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs
@@ -134,7 +134,7 @@ impl Cache {
             .open(&index_path)?;
 
         // cacache format uses newline as entry separator (see cacache entry-index.js)
-        // Only add newline prefix if file already has content, to maintain backwards compatibility
+        // Only add newline prefix if file already has content, to maintain backwards compatibility with previous versions of prefetch-npm-deps, which handled this case incorrectly.
         let needs_newline = fs::metadata(&index_path)
             .map(|m| m.len() > 0)
             .unwrap_or(false);
