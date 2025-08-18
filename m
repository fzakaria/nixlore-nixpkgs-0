From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Mon, 18 Aug 2025 11:57:52 +0000
Message-ID: <430436.c3196349388@nixpkgs.nixlore.dev>
In-Reply-To: <430436@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#issuecomment-3196349388
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying this patch should be enough to fix `etcd_3_6` with Go 1.24/1.25, no need to consume from main if you don't want to:

https://github.com/etcd-io/etcd/pull/19440/commits/31650ab0c8df43af05fc4c13b48ffee59271eec7

```diff
diff --git a/pkgs/servers/etcd/3_6/default.nix b/pkgs/servers/etcd/3_6/default.nix
index 3b9ce7a41f1d..8aaaa1a51710 100644
--- a/pkgs/servers/etcd/3_6/default.nix
+++ b/pkgs/servers/etcd/3_6/default.nix
@@ -16,11 +16,19 @@ let
   etcdServerVendorHash = "sha256-folCTfTk3m15VMTOZLD7iHNix2C6BqYDhBJu9xK9QSE=";
   etcdUtlVendorHash = "sha256-0/RTW4mZfmCCGETZkGxYsErMIOtEwSVHgZ25OnBtDOY=";
 
-  src = fetchFromGitHub {
-    owner = "etcd-io";
-    repo = "etcd";
-    rev = "c218423621d0f574b709a2c5920970669e00f21c";
-    hash = etcdSrcHash;
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "etcd-io";
+      repo = "etcd";
+      tag = "v${version}";
+      hash = etcdSrcHash;
+    };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/etcd-io/etcd/commit/31650ab0c8df43af05fc4c13b48ffee59271eec7.patch";
+        hash = "sha256-Q94HOLFx2fnb61wMQsAUT4sIBXfxXqW9YEayukQXX18=";
+      })
+    ];
   };
```
