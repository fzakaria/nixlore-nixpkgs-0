From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cine: init at 1.0.9
Date: Sat, 21 Feb 2026 12:47:49 +0000
Message-ID: <492664.rc2836155491@nixpkgs.nixlore.dev>
In-Reply-To: <492664.rc2836130249@nixpkgs.nixlore.dev>
References: <492664@nixpkgs.nixlore.dev> <492664.rc2836130249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492664#discussion_r2836155491
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cine/package.nix b/pkgs/by-name/ci/cine/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  preFixup = ''
> +    makeWrapperArgs+=(
> +      "''${gappsWrapperArgs[@]}"
> +    )
> +
> +    wrapProgram $out/bin/cine \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]} \
> +      ''${makeWrapperArgs[@]}

I think I fixed it now, since it's using buildPythonApplication now the hooks should be working, right? I think I originally misunderstood what makeWrapperArgs was for
