From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Fri, 10 Apr 2026 03:03:43 +0000
Message-ID: <486972.rc3061798006@nixpkgs.nixlore.dev>
In-Reply-To: <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev> <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#discussion_r3061798006
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracearr/package.nix b/pkgs/by-name/tr/tracearr/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    makeWrapper
> +    nodejs
> +    pnpmConfigHook
> +    pnpm_10
> +    turbo
> +  ];
> +
> +  buildInputs = [ nodejs ];

`nodejs` is already in `nativeBuildInputs`. The runtime reference is captured by the `makeWrapper` call using `${lib.getExe nodejs}`, so having it in `buildInputs` as well serves no purpose.
