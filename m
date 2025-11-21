From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.*: refactor to modern conventions
Date: Fri, 21 Nov 2025 14:58:17 +0000
Message-ID: <463772.rc2550038668@nixpkgs.nixlore.dev>
In-Reply-To: <463772.patch.d0ff9e414d5f@nixpkgs.nixlore.dev>
References: <463772@nixpkgs.nixlore.dev> <463772.patch.d0ff9e414d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463772#discussion_r2550038668
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ti/tix/package.nix b/pkgs/development/tcl-modules/by-name/ti/tix/package.nix
> @@ -52,11 +52,11 @@ tcl.mkTclDerivation {
> [...]
>      description = "Widget library for Tcl/Tk";
>      homepage = "https://tix.sourceforge.net/";
> -    platforms = platforms.all;
> -    license = with licenses; [
> +    platforms = lib.platforms.all;
> +    license = with lib.licenses; [
>        bsd2 # tix
>        gpl2 # patches from portage

The `with lib.licenses;` should be removed for consistency with the PR's goal of eliminating `with` statements from meta blocks. The license attributes should be fully qualified as `lib.licenses.bsd2` and `lib.licenses.gpl2`.
```suggestion
    license = [
      lib.licenses.bsd2 # tix
      lib.licenses.gpl2 # patches from portage
```
