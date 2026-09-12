From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 16:36:04 +0000
Message-ID: <562613.rc3996861875@nixpkgs.nixlore.dev>
In-Reply-To: <562613.patch.e41b3b0baca5@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev> <562613.patch.e41b3b0baca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#discussion_r3996861875
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -168,7 +170,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # The check phase reaches /etc/resolv.conf through libredirect, which works
> +  # by LD_PRELOAD and is therefore inert in a statically linked binary. A
> +  # static build would run the tests with no resolver configuration at all and
> +  # fail before reaching them, so it packages without checking; the unit and
> +  # integ jobs cover that code on the dynamic path
> +  doCheck = !stdenv.hostPlatform.isStatic;
>  
>    # 2026-06-24: Tuwunel has 16 integration tests. Cargo turns each of these

I think we need one more change.

If we're not running integration tests anymore, we don't need `checkType = "debug"` or the comment.
