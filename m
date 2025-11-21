From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.*: refactor to modern conventions
Date: Fri, 21 Nov 2025 14:58:17 +0000
Message-ID: <463772.rc2550038689@nixpkgs.nixlore.dev>
In-Reply-To: <463772.patch.d0ff9e414d5f@nixpkgs.nixlore.dev>
References: <463772@nixpkgs.nixlore.dev> <463772.patch.d0ff9e414d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463772#discussion_r2550038689
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
> @@ -58,11 +58,11 @@ mkTclDerivation rec {
> [...]
> +  meta = {
>      description = "GNU readline for interactive tcl shells";
>      homepage = "https://github.com/flightaware/tclreadline";
> -    license = licenses.bsd3;
> -    maintainers = with maintainers; [ fgaz ];
> -    platforms = platforms.all;
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ fgaz ];

For consistency with the PR's goal of eliminating `with` statements from meta blocks, the maintainers field should be fully qualified as `lib.maintainers` instead of using `with lib.maintainers;`. Change to: `maintainers = [ lib.maintainers.fgaz ];`
```suggestion
    maintainers = [ lib.maintainers.fgaz ];
```
