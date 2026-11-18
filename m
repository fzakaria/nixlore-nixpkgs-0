From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 18 Nov 2026 20:58:43 +0000
Message-ID: <560397.rc4620741337@nixpkgs.nixlore.dev>
In-Reply-To: <560397.rc4620255785@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.rc4620255785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4620741337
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

You can see my other comments on this below, but the fix I came up with was simply to do
`ln -fs ${cfg.package.jetbrains.jdk-21}/lib/openjdk/lib/* $kcefDir`
Whether or not this is desirable or not is yet to be seen, but it is what I did.
