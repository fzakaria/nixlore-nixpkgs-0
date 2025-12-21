From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Sun, 21 Dec 2025 19:58:15 +0000
Message-ID: <471079.rc2638069048@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc2637270964@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc2637270964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r2638069048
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

Got it. Others can chime in here, but IMO `ark --install` is something we should handle automatically if there's a decent way to do it.

Zed works with `JUPYTER_PATH` so you could support jupyter, zed, probably more with the following (not perfect since lib.Exe points to jupyter-notebook and not jupyter-lab).

```patch
diff --git a/pkgs/development/r-modules/wrapper-ark.nix b/pkgs/development/r-modules/wrapper-ark.nix
index 8ebda88ed..09019fa87 100644
--- a/pkgs/development/r-modules/wrapper-ark.nix
+++ b/pkgs/development/r-modules/wrapper-ark.nix
@@ -7,7 +7,7 @@
   jq,
   recommendedPackages,
   packages,
-  jupyter,
+  ide,
 }:

 runCommand (ark.name + "-wrapper")
@@ -47,6 +47,7 @@ runCommand (ark.name + "-wrapper")
       | jq --arg R_LIBS_SITE "$R_LIBS_SITE" '.env["R_LIBS_SITE"] = $R_LIBS_SITE' > kernel.tmp
     mv kernel.tmp $out/share/kernels/ark/kernel.json

-    makeWrapper ${jupyter}/bin/jupyter $out/bin/jupyter \
+    export binName=${lib.lists.last (lib.strings.split "/" (lib.getExe ide))}
+    makeWrapper ${lib.getExe ide} $out/bin/$binName \
       --set JUPYTER_PATH $out/share
   ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1c3d9f57..a670fad7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8906,7 +8906,7 @@ with pkgs;
     ];
     # Override this attribute to register additional libraries.
     packages = [ ];
-    jupyter = jupyter;
+    ide = jupyter;
   };

   radianWrapper = callPackage ../development/r-modules/wrapper-radian.nix {
```

Then you can override the default `ide`.

```bash
nix-shell -I nixpkgs=. -p 'pkgs.arkWrapper.override { packages = with pkgs.rPackages; [ggplot2 ]; ide=pkgs.zed-editor;}'
```

Alternatively, if we can just export `JUPYTER_PATH` when the wrapper initializes, any program that uses that environment variable should just work. That might be the best solution but I'm not sure how to set `JUPYTER_PATH` in runCommand.
