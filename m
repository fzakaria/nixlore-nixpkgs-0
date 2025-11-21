From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.*: refactor to modern conventions
Date: Fri, 21 Nov 2025 14:58:17 +0000
Message-ID: <463772.rc2550038648@nixpkgs.nixlore.dev>
In-Reply-To: <463772.patch.d0ff9e414d5f@nixpkgs.nixlore.dev>
References: <463772@nixpkgs.nixlore.dev> <463772.patch.d0ff9e414d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463772#discussion_r2550038648
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
> @@ -67,12 +67,12 @@ tcl.mkTclDerivation rec {
> [...]
>      homepage = "https://expect.sourceforge.net/";
> -    license = licenses.publicDomain;
> -    platforms = platforms.unix;
> +    license = lib.licenses.publicDomain;
> +    platforms = lib.platforms.unix;
>      mainProgram = "expect";
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> +    maintainers = with lib.maintainers; [ SuperSandro2000 ];

For consistency with the PR's goal of eliminating `with` statements from meta blocks, the maintainers field should be fully qualified as `lib.maintainers` instead of using `with lib.maintainers;`. Change to: `maintainers = [ lib.maintainers.SuperSandro2000 ];`
```suggestion
    maintainers = [ lib.maintainers.SuperSandro2000 ];
```
