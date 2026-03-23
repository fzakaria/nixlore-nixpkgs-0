From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] varnish80: init at 8.0.1
Date: Mon, 23 Mar 2026 09:34:36 +0000
Message-ID: <501601.rc2973870977@nixpkgs.nixlore.dev>
In-Reply-To: <501601.patch.da682172da2b@nixpkgs.nixlore.dev>
References: <501601@nixpkgs.nixlore.dev> <501601.patch.da682172da2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501601#discussion_r2973870977
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/modules.nix b/pkgs/servers/varnish/modules.nix
> @@ -59,4 +59,21 @@ in
> [...]
> +        # common fetcher fails because 0.27.0 is both a branch and a tag. Hardcoding revision instead.
> +        src = fetchFromGitHub {
> +          owner = "varnish";
> +          repo = "varnish-modules";
> +          rev = "dae799bb3e5ccaed5af500ff03d00e6f992a087b";
> +          inherit hash;
> +        };
> +      });

```diff
diff --git a/pkgs/servers/varnish/modules.nix b/pkgs/servers/varnish/modules.nix
index e2260d8b5479..3dc5943fb152 100644
--- a/pkgs/servers/varnish/modules.nix
+++ b/pkgs/servers/varnish/modules.nix
@@ -22,7 +22,7 @@ let
       src = fetchFromGitHub {
         owner = "varnish";
         repo = "varnish-modules";
-        rev = version;
+        tag = version;
         inherit hash;
       };

@@ -59,21 +59,8 @@ in
     version = "0.26.0";
     hash = "sha256-xKMOkqm6/GoBve0AhPqyVMQv/oh5Rtj6uCeg/yId7BU=";
   };
-  modules27 =
-    let
-      hash = "sha256-1hE+AKsC6Td+Al7LFN6bgPicU8dtWd3A8PP7VKZLvYM=";
-    in
-    (common {
-      version = "0.27.0";
-      inherit hash;
-    }).overrideAttrs
-      (_: {
-        # common fetcher fails because 0.27.0 is both a branch and a tag. Hardcoding revision instead.
-        src = fetchFromGitHub {
-          owner = "varnish";
-          repo = "varnish-modules";
-          rev = "dae799bb3e5ccaed5af500ff03d00e6f992a087b";
-          inherit hash;
-        };
-      });
+  modules27 = common {
+    version = "0.27.0";
+    hash = "sha256-1hE+AKsC6Td+Al7LFN6bgPicU8dtWd3A8PP7VKZLvYM=";
+  };
 }
```

works for me as a fix.
