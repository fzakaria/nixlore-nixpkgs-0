From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gitlab-container-registry: remove urlcache patch
Date: Mon, 25 Aug 2025 13:09:53 +0000
Message-ID: <436772.patch.53f7ee0fe06c@nixpkgs.nixlore.dev>
In-Reply-To: <436772@nixpkgs.nixlore.dev>
References: <436772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436772/commits/53f7ee0fe06c11a78e66a2bb161440f1b24e6d65
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [patch] has been merged upstream.

[patch]: https://gitlab.com/gitlab-org/container-registry/-/merge_requests/2447
---
 .../fix-broken-urlcache-tests.diff            | 22 -------------------
 .../gi/gitlab-container-registry/package.nix  |  6 -----
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gitlab-container-registry/fix-broken-urlcache-tests.diff

diff --git a/pkgs/by-name/gi/gitlab-container-registry/fix-broken-urlcache-tests.diff b/pkgs/by-name/gi/gitlab-container-registry/fix-broken-urlcache-tests.diff
deleted file mode 100644
index 2da75604d95f..000000000000
--- a/pkgs/by-name/gi/gitlab-container-registry/fix-broken-urlcache-tests.diff
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/registry/storage/driver/middleware/urlcache/urlcache_test.go b/registry/storage/driver/middleware/urlcache/urlcache_test.go
-index 67ef4abc0e..6644c80837 100644
---- a/registry/storage/driver/middleware/urlcache/urlcache_test.go
-+++ b/registry/storage/driver/middleware/urlcache/urlcache_test.go
-@@ -37,7 +37,7 @@
- 			name:        "missing redis cache",
- 			options:     make(map[string]any),
- 			wantErr:     true,
--			errContains: "urlcache middleware requires `cache` Redis configured",
-+			errContains: "`_redisCache` key has not been passed to urlcache middleware",
- 		},
- 		{
- 			name: "default configuration with redis",
-@@ -231,7 +231,7 @@
- 				"_redisCache": "not a redis cache",
- 			},
- 			wantErr:     true,
--			errContains: "unusable redis cache object",
-+			errContains: "redis cache passed to the middleware cannot be used as the type is wrong",
- 		},
- 	}
- 
diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index cbf8c0f80ede..cae22a7cc72e 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -17,12 +17,6 @@ buildGoModule rec {
     hash = "sha256-XACKJW5sRXNM4Q24DXEVtjzhVfxoBd+JWHJr1s01ocA=";
   };
 
-  patches = [
-    # https://gitlab.com/gitlab-org/container-registry/-/merge_requests/2447
-    # Can be removed with next released when merged
-    ./fix-broken-urlcache-tests.diff
-  ];
-
   vendorHash = "sha256-J4p3vXLmDFYl/z6crqanlmG1FB4Dq04HLx9IhC3usQ4=";
 
   checkFlags =
