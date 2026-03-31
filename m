From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luxtorpeda: init at 76.2.0
Date: Tue, 31 Mar 2026 13:54:13 +0000
Message-ID: <504250.rc3016085540@nixpkgs.nixlore.dev>
In-Reply-To: <504250@nixpkgs.nixlore.dev>
References: <504250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250#discussion_r3016085540
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luxtorpeda-bin/package.nix b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    echo "${finalAttrs.pname} should not be installed into environments. Please use programs.steam.extraCompatPackages instead." > $out
> +
> +    mkdir -p $steamcompattool
> +    cp -r $src/* $steamcompattool/

We should honor patchPhase and copy from the current directory.
