From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex-security: init at 0.1.31
Date: Thu, 10 Sep 2026 22:50:53 +0000
Message-ID: <548525.rc3984191095@nixpkgs.nixlore.dev>
In-Reply-To: <548525.patch.73f75429dd63@nixpkgs.nixlore.dev>
References: <548525@nixpkgs.nixlore.dev> <548525.patch.73f75429dd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548525#discussion_r3984191095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-security/package.nix b/pkgs/by-name/co/codex-security/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # Reinstall with only the production dependencies to keep the closure small.
> +    rm -rf node_modules

Do we really need to rm node_modules to reinstall? Otherwise are not doing that
