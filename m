From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel: bazel_6 -> bazel_7; bazel_6: drop
Date: Sun, 24 Aug 2025 02:26:50 +0000
Message-ID: <435096.rc2296444417@nixpkgs.nixlore.dev>
In-Reply-To: <435096.patch.6da76297f0c9@nixpkgs.nixlore.dev>
References: <435096@nixpkgs.nixlore.dev> <435096.patch.6da76297f0c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435096#discussion_r2296444417
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
> @@ -43,10 +43,10 @@ buildBazelPackage rec {
>    dontAddBazelOpts = true;
>    removeRulesCC = false;
>  
> -  inherit bazel;
> +  bazel = bazel_7;
>  
>    fetchAttrs = {

I found that mozc was not building on x86_64-linux. Bazel 7 introduced a platform-dependent file in the FOD.
Applying this patch should fix the issue.

```diff
   fetchAttrs = {
-    sha256 = "sha256-+N7AhSemcfhq6j0IUeWZ0DyVvr1l5FbAkB+kahTy3pM=";
+    hash = "sha256-c+v2vWvTmwJ7MFh3VJlUh+iSINjsX66W9K0UBX5K/1s=";

-    # remove references of buildInputs and zip code files
     preInstall = ''
-      rm -rv $bazelOut/external/{ibus,qt_linux,zip_code_*}
+      # Remove zip code data. It will be replaced with jp-zip-codes from nixpkgs
+      rm -rv "$bazelOut"/external/zip_code_{jigyosyo,ken_all}
+      # Remove references to buildInputs
+      rm -rv "$bazelOut"/external/{ibus,qt_linux}
+      # Remove reference to the host platform
+      rm -rv "$bazelOut"/external/host_platform
     '';
   };
```
