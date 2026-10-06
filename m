From: "juliendiot42" <juliendiot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Tue, 06 Oct 2026 09:40:09 +0000
Message-ID: <552051.c6013551165@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#issuecomment-6013551165
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear all,

I am afraid this update broke the example usage of `pkgs.rPackages.buildRPackage` provided at https://nixos.wiki/wiki/R#Install_an_R-package_from_GitHub:

```nix
rmark = pkgs.rPackages.buildRPackage {
        name = "rmarkdown";
        src = pkgs.fetchFromGitHub{
          owner = "rstudio";
          repo = "rmarkdown";
          rev = "b87ca50c8c4d5a5876333b598aed4eb84de925a3";
          sha256 = "12mhmmibizbxgmsns80c8h97rr7rclv9hz98zpgsl26hw3s4l0vm";
        };
   propagatedBuildInputs = with pkgs.rPackages; [bslib evaluate jsonlite knitr stringr tinytex yaml xfun];
      };
```

Where only `name` is given (not `pname` nor `version`).

Indeed, at pkgs/development/r-modules/generic-builder.nix:105-109

```nix
    stripDebugList = [
      "library/${attrs.pname}/libs"
      # Note: this is non-standard, but some packages do place binaries here via custom install logic (e.g. via install.libs.R)
      "library/${attrs.pname}/bin"
    ];
```

`stripDebugList` requires `pname` (not present in the example). 

One can easily fix a broken R package install by providing `pname` **and** a `version` to `buildRPackage` instead of just `name` eg. 

```diff
rmark = pkgs.rPackages.buildRPackage {
-        name = "rmarkdown";
+        pname = "rmarkdown";
+        version = "2.18.1";
        src = pkgs.fetchFromGitHub{
          owner = "rstudio";
          repo = "rmarkdown";
          rev = "b87ca50c8c4d5a5876333b598aed4eb84de925a3";
          sha256 = "12mhmmibizbxgmsns80c8h97rr7rclv9hz98zpgsl26hw3s4l0vm";
        };
   propagatedBuildInputs = with pkgs.rPackages; [bslib evaluate jsonlite knitr stringr tinytex yaml xfun];
      };
```

Since wiki the example is given with `name` only it could make sense to keep the function compatible with it. Probably several users have in their flakes/configs some calls of `buildRPackage` with `name` only, or new nix and R  users will follow the example. It would avoid them the struggle to understand and fix their R package build.


I believe this could fix `buildRPackage` (I didn't test).
 
```diff
    stripDebugList = [
-      "library/${attrs.pname}/libs"
+      "library/${attrs.name or attrs.pname}/libs"
      # Note: this is non-standard, but some packages do place binaries here via custom install logic (e.g. via install.libs.R)
-      "library/${attrs.pname}/bin"
+      "library/${attrs.name or attrs.pname}/bin"
    ];
```

I can make a PR if you want.

Best regard
JD
