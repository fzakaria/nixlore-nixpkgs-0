From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.trackio: init at 0.26.0
Date: Tue, 09 Jun 2026 18:50:13 +0000
Message-ID: <529960.rc3383074690@nixpkgs.nixlore.dev>
In-Reply-To: <529960.patch.be123c7166d9@nixpkgs.nixlore.dev>
References: <529960@nixpkgs.nixlore.dev> <529960.patch.be123c7166d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529960#discussion_r3383074690
X-GitHub-Login: RossSmyth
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

I would recommend using `npmBuildHook`, it will pick-up on the build root and other npm flags that can be set automatically. You'll want to disable the automatic portion then run it manually in the build phase.
