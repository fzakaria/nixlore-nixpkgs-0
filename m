From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peazip: keep system backends when configuration is incomplete
Date: Fri, 13 Nov 2026 19:10:30 +0000
Message-ID: <560192.rc4567504613@nixpkgs.nixlore.dev>
In-Reply-To: <560192.rc4502951518@nixpkgs.nixlore.dev>
References: <560192@nixpkgs.nixlore.dev> <560192.rc4502951518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560192#discussion_r4567504613
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
> @@ -36,7 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      # set it to use compression programs from $PATH
> -    substituteInPlace dev/peach.pas --replace-fail "  HSYSBIN       = 0;" "  HSYSBIN       = 2;"
> +    substituteInPlace dev/peach.pas \
> +      --replace-fail "  HSYSBIN       = 0;" "  HSYSBIN       = 2;" \
> +      --replace-fail "sys7zlin:=0;" "sys7zlin:=HSYSBIN;"

Agreed. PeaZip has GitHub issues disabled, so I sent the fix upstream as a PR instead: https://github.com/peazip/PeaZip/pull/232. It makes the default and the out-of-range fallback of `sys7zlin` use `HSYSBIN`, so the override no longer depends on how far the config read gets. I'm closing this one; once that lands in a release the package needs no patch for it.

Written with Claude Code.
