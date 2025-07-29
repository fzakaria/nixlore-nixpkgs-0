From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Tue, 29 Jul 2025 07:00:35 +0000
Message-ID: <426156.rc2238738191@nixpkgs.nixlore.dev>
In-Reply-To: <426156.patch.417827da0361@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.patch.417827da0361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2238738191
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -15,6 +15,12 @@ lib.packagesFromDirectoryRecursive {
>      inherit (pkgs) codeium;
>    };
>  
> +  eaf.withApps =
> +    enabledApps:
> +    callPackage ./manual-packages/eaf {
> +      inherit enabledApps;
> +    };

I am not a fan of this directory structure because

- EAF apps are not "exposed" in `emacs.pkgs`.  This makes it harder to build them in CI.
- We should try to use `lib.packagesFromDirectoryRecursive` if possible.  And I think we can use that for EAF and its apps.


Maybe this structure is better?
```
manual-packages/eaf/package.nix -- the wrapper logic, see also manual-packages/treesit-grammars/package.nix
manual-packages/emacs-application-framework/package.nix -- emacs/emacs-application-framework itself without any apps
manual-packages/eaf-pdf-viewer/package.nix -- eaf apps
```
