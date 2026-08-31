From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Mon, 31 Aug 2026 19:23:38 +0000
Message-ID: <552047.rc3897640306@nixpkgs.nixlore.dev>
In-Reply-To: <552047.rc3897602269@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev> <552047.rc3897602269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#discussion_r3897640306
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/6/eggDerivation.nix b/pkgs/development/compilers/chicken/6/eggDerivation.nix
> @@ -0,0 +1,103 @@
> [...]
> +      chicken-install -cached -no-install -host ${lib.escapeShellArgs chickenInstallFlags}
> +      runHook postBuild
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      ${eggCacheSetup}

Ah right, that's because `installPhase` is run in the same shell context that `buildPhase` ran in before, i.e. changes to environment variables remain visible.
