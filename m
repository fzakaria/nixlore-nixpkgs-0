From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Mon, 30 Mar 2026 12:03:04 +0000
Message-ID: <487046.rc3009355982@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3009355982
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,85 @@
> [...]
> +    "--filter=test"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir "$out"
> +    cp -r dist/* "$out"

very nitpicky but `*` won't catch hidden files if `dotglob` isn't enabled, `dist/.` achieves the same thing but doesn't rely on `dotglob` (and is also just better imo as it doesn't blow up the arg list for the `cp` command)
