From: "daddykotex" <daddykotex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Tue, 05 May 2026 17:50:19 +0000
Message-ID: <507531.c4381691392@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4381691392
X-GitHub-Login: daddykotex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: After re-reading I think my post is unclear, I just wanted to highlight that I think the failure in the fish test for `direnv` is genuine and that something is broken with the `fish` package in the recent nixpkgs.

I'm not entirely sure if this is related or not. But for me too, `direnv` check fail phase, but if I disable it, my configuration will build, but then I can't run `fish`. I assume this is why `direnv` fails.

I use `home-manager` on a Mac. For everything to work again, I had to pin my nixpkgs to an older sha (suggested by @puppe , thanks for that!). Here is the diff of my `flake.lock`:

```diff
diff --git a/flake.lock b/flake.lock
index 5edcc90..5ebf5a1 100644
--- a/flake.lock
+++ b/flake.lock
@@ -911,17 +911,17 @@
     },
     "nixpkgs_3": {
       "locked": {
-        "lastModified": 1776946615,
-        "narHash": "sha256-Q4SmvLr7PxHm9BLCcsKf4iH3IzIZgqFxV/bk5j4H6AM=",
+        "lastModified": 1775286898,
+        "narHash": "sha256-w9ij48PxqWzLa6wfo9eWGAvIl0gEPCsW/FEwzKZ0hfI=",
         "owner": "NixOS",
         "repo": "nixpkgs",
-        "rev": "6ea81a59ced133851d02042d2ba8c2911fd54546",
+        "rev": "9b8e6819224551756919099c1fce6e347f5a3803",
         "type": "github"
       },
       "original": {
         "owner": "NixOS",
-        "ref": "release-25.11",
         "repo": "nixpkgs",
+        "rev": "9b8e6819224551756919099c1fce6e347f5a3803",
         "type": "github"
       }
     },
```
