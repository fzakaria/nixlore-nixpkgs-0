From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Wed, 29 Oct 2025 15:23:09 +0000
Message-ID: <456138.rc2473780447@nixpkgs.nixlore.dev>
In-Reply-To: <456138.patch.1f74d7a2bd47@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev> <456138.patch.1f74d7a2bd47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#discussion_r2473780447
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6320,7 +6320,7 @@ with pkgs;
>        null;
>    bintoolsNoLibc = wrapBintoolsWith {
>      bintools = bintools-unwrapped;
> -    libc = targetPackages.preLibcHeaders;
> +    libc = targetPackages.preLibcHeaders or preLibcHeaders;

I see: this was the only use of `targetPackages.preLibcHeaders` that did _not_ include this `or` clause.
