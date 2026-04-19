From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 10.2.2 -> 11.0.0
Date: Sun, 19 Apr 2026 09:59:45 +0000
Message-ID: <502485.rc3106648824@nixpkgs.nixlore.dev>
In-Reply-To: <502485.rc3005186987@nixpkgs.nixlore.dev>
References: <502485@nixpkgs.nixlore.dev> <502485.rc3005186987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502485#discussion_r3106648824
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -449,7 +461,7 @@ stdenv.mkDerivation (finalAttrs: {
>      }
>      # userOnly: https://qemu.readthedocs.io/en/v9.0.2/user/main.html
>      // lib.optionalAttrs userOnly {
> -      platforms = with lib.platforms; (linux ++ freebsd ++ openbsd ++ netbsd);
> +      platforms = with lib.platforms; lib.intersectLists _64bit (linux ++ freebsd ++ openbsd ++ netbsd);

I'd prefer to keep explicitly listing BSDs, because they're all implemented separately and some other BSD wouldn't work, AIUI.
