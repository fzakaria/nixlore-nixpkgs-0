From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qb64pe: init at 4.2.0
Date: Thu, 22 Jan 2026 10:59:56 +0000
Message-ID: <464040.rc2716406609@nixpkgs.nixlore.dev>
In-Reply-To: <464040.patch.9b07a8499427@nixpkgs.nixlore.dev>
References: <464040@nixpkgs.nixlore.dev> <464040.patch.9b07a8499427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464040#discussion_r2716406609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qb64pe/package.nix b/pkgs/by-name/qb/qb64pe/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +          # e.g. NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu
> +          nix_cc_wrapper_target_host="$(printenv | grep ^NIX_CC_WRAPPER_TARGET_HOST | sed 's/=.*//')"
> +          wrapProgram  $out/bin/qb64pe \
> +            --prefix PATH : ${
> +              lib.makeBinPath [
> +                gcc
> +                gnumake
> +                dialogPkg

If we would suffix PATH, the program would either take the user provided package or the fallback. I do not think we need an agreement to change that as it just causes a needless rebuild.
