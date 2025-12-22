From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Mon, 22 Dec 2025 17:35:09 +0000
Message-ID: <471079.rc2640669858@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc2637270964@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc2637270964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r2640669858
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-ark.nix b/pkgs/development/r-modules/wrapper-ark.nix
> @@ -0,0 +1,38 @@
> [...]
> +      priority = (ark.meta.priority or lib.meta.defaultPriority) - 1;
> +    };
> +  }
> +  ''
> +    makeWrapper "${ark}/bin/ark" "$out/bin/ark" \
> +      --prefix "R_HOME" ":" "${R}/lib/R" \
> +      --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE" \
> +  ''

Ah, the correct way to set an environment variable like `JUPYTER_PATH` seems to be with $out/nix-support/setup-hook. I think this might be the way to go.

```patch
diff --git a/pkgs/development/r-modules/wrapper-ark.nix b/pkgs/development/r-modules/wrapper-ark.nix
index 8ebda88ed..7b16e77f0 100644
--- a/pkgs/development/r-modules/wrapper-ark.nix
+++ b/pkgs/development/r-modules/wrapper-ark.nix
@@ -7,7 +7,6 @@
   jq,
   recommendedPackages,
   packages,
-  jupyter,
 }:

 runCommand (ark.name + "-wrapper")
@@ -35,7 +34,7 @@ runCommand (ark.name + "-wrapper")
   }

   ''
-    mkdir -p $out/share
+    mkdir -p $out/share $out/nix-support

     makeWrapper "${ark}/bin/ark" "$out/bin/ark" \
       --prefix "R_HOME" ":" "${R}/lib/R" \
@@ -47,6 +46,5 @@ runCommand (ark.name + "-wrapper")
       | jq --arg R_LIBS_SITE "$R_LIBS_SITE" '.env["R_LIBS_SITE"] = $R_LIBS_SITE' > kernel.tmp
     mv kernel.tmp $out/share/kernels/ark/kernel.json

-    makeWrapper ${jupyter}/bin/jupyter $out/bin/jupyter \
-      --set JUPYTER_PATH $out/share
+    echo "export JUPYTER_PATH=$out/share" > $out/nix-support/setup-hook
   ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1c3d9f57..2a80ebcd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8906,7 +8906,6 @@ with pkgs;
     ];
     # Override this attribute to register additional libraries.
     packages = [ ];
-    jupyter = jupyter;
   };

   radianWrapper = callPackage ../development/r-modules/wrapper-radian.nix {
```

Then you can `nix-shell -I nixpkgs=. -p 'arkWrapper.override { packages = with pkgs.rPackages; [ggplot2]; }' -p pkgs.jupyter` and replace jupyter with zed-editor or your editor of choice that supports kernels.

I think this is the most flexible solution and is more in line with what I'd expect a wrapper to do.
