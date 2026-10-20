From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-cli: init at 22.2.3
Date: Tue, 20 Oct 2026 22:21:29 +0000
Message-ID: <574067.rc4330958434@nixpkgs.nixlore.dev>
In-Reply-To: <574067.patch.7d04a0f0a55a@nixpkgs.nixlore.dev>
References: <574067@nixpkgs.nixlore.dev> <574067.patch.7d04a0f0a55a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574067#discussion_r4330958434
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-cli/package.nix b/pkgs/by-name/an/angular-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ng --suffix PATH : ${lib.makeBinPath [ git ]}

Is git really necessary? Just asking because I also built angular-cli for an open project which used it for building and it worked without git. However I don’t personally use angular-cli.
