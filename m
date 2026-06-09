From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Tue, 09 Jun 2026 20:50:24 +0000
Message-ID: <511134.rc3383762235@nixpkgs.nixlore.dev>
In-Reply-To: <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3383762235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    runHook preBuild
> +
> +    # boostrap lute0
> +    ninja lute/cli/lute
> +
> +    # generate Luau code
> +    pushd ..
> +    $OLDPWD/lute/cli/lute tools/luthier.luau generate

Lets not use OLDPWD here but the directory name.

Also this is not cross friendly, but that can also be solved in another PR.
