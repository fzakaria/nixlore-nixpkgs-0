From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacsPackages.wat-mode: switch to `nix-update-script`"
Date: Sat, 08 Aug 2026 17:17:55 +0000
Message-ID: <550498.c5227234049@nixpkgs.nixlore.dev>
In-Reply-To: <550498@nixpkgs.nixlore.dev>
References: <550498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550498#issuecomment-5227234049
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. it just gave me the wrong hash:
> 
> 
> ```diff
> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
> index e4bb260d14b4..8b22af3dd599 100644
> --- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
> +++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
> @@ -7,13 +7,13 @@
> 
>  melpaBuild {
>    pname = "wat-mode";
> -  version = "0-unstable-2022-07-13";
> +  version = "0-unstable-2022-07-12";
> 
>    src = fetchFromGitHub {
>      owner = "devonsparks";
>      repo = "wat-mode";
>      rev = "46b4df83e92c585295d659d049560dbf190fe501";
> -    hash = "sha256-jV5V3TRY+D3cPSz3yFwVWn9yInhGOYIaUTPEhsOBxto=";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
>    };
> 
>    passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> ```

How do you get this diff?

If you run `unstableGitUpdater` against the head of my PR branch `pr/wat-mode-revert`, it will fail because there is no newer `rev`, which works as intended.

```
$ NIX_PATH=nixpkgs=$PWD nix-shell maintainers/scripts/update.nix --arg skip-prompt true --argstr package emacs.pkgs.wat-mode
...
update-source-version: error: Failed to replace source revision '46b4df83e92c585295d659d049560dbf190fe501' to '46b4df83e92c585295d659d049560dbf190fe501' in 'emacs.pkgs.wat-mode'!`
```
