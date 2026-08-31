From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Mon, 31 Aug 2026 19:18:28 +0000
Message-ID: <552047.rc3897602269@nixpkgs.nixlore.dev>
In-Reply-To: <552047.patch.2311b62b342e@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev> <552047.patch.2311b62b342e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#discussion_r3897602269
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

Empirically, it's not necessary to include this here, i.e. doing it in `buildPhase` alone appears to be sufficient at least for my test case (the `clojurian` egg).
