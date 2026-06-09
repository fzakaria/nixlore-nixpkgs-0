From: "bileamScheuvens" <bileamScheuvens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.trackio: init at 0.26.0
Date: Tue, 09 Jun 2026 20:42:53 +0000
Message-ID: <529960.rc3383723089@nixpkgs.nixlore.dev>
In-Reply-To: <529960.rc3383074690@nixpkgs.nixlore.dev>
References: <529960@nixpkgs.nixlore.dev> <529960.rc3383074690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529960#discussion_r3383723089
X-GitHub-Login: bileamScheuvens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trackio/default.nix b/pkgs/development/python-modules/trackio/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    npmHooks.npmConfigHook
> +  ];
> +
> +  preBuild = ''
> +    pushd trackio/frontend
> +    npm run build
> +    popd
> +  '';

Thanks, though I'm not sure I fully understand. Added the buildhook but never manually called it. Also still need to set the npmRoot, otherwise it looks for a package-json in the wrong place. It works but seems like its not exactly what you suggested?
