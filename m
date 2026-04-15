From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 15 Apr 2026 10:05:30 +0000
Message-ID: <506150.rc3085632819@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3085632819
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  {
> +    doInstallCheck = true;
> +    nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +    # for nixpkgs-vet
> +    strictDeps = true;
> +    __structuredAttrs = true;
> +  }

I first passed these attributes as inputs to `buildFHSEnv`, but they had no effect. Instead, they can be added to the output of `buildFHSEnv` like so.
