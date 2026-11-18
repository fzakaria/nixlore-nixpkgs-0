From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 18 Nov 2026 20:25:25 +0000
Message-ID: <560397.rc4620296985@nixpkgs.nixlore.dev>
In-Reply-To: <560397.rc4620255785@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.rc4620255785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4620296985
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -179,65 +273,112 @@ in
> [...]
> -          Type = "simple";
> -          Restart = "on-failure";
> +      preStart = ''
> +        # Patch Jetbrains JCEF
> +        kcefDir=${serverDir}/bin/kcef
> +        rm -rf $kcefDir
> +        mkdir -p $kcefDir
> +        ln -fs ${cfg.package.jetbrains.jdk-21}/lib/openjdk/lib $kcefDir

Another possible solution is to make a derivation from the jetbrains kcef library with the desired directory structure, then link that directly to $kcefDir.
