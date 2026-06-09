From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.17.0
Date: Tue, 09 Jun 2026 06:09:00 +0000
Message-ID: <529669.rc3378289987@nixpkgs.nixlore.dev>
In-Reply-To: <529669.rc3376541688@nixpkgs.nixlore.dev>
References: <529669@nixpkgs.nixlore.dev> <529669.rc3376541688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529669#discussion_r3378289987
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X=main.version=${finalAttrs.version}"
> +    "-X=main.commit=${finalAttrs.src.rev}"
> +  ];
> +
> +  preBuild = ''
> +    npm --prefix="$npmRoot" run build

Do I need npmBuildHook? The npm build needs to happen before `cp` in the preBuild phase so I call `npm` manually there and adding it to nativeBuildInputs doesn't seem to have any effect.
