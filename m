From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: init at 6.0.0-rc.13
Date: Tue, 03 Feb 2026 06:34:23 +0000
Message-ID: <485402.rc2757434900@nixpkgs.nixlore.dev>
In-Reply-To: <485402.rc2747438955@nixpkgs.nixlore.dev>
References: <485402@nixpkgs.nixlore.dev> <485402.rc2747438955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485402#discussion_r2757434900
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  cargoBuildFlags = [ "--package=zpm" ];
> +  cargoTestFlags = [ "--package=zpm" ];
> +
> +  # yarn is the Yarn Switch binary (zpm-switch package), yarn-bin is the actual package manager (zpm package)
> +  # See https://yarn6.netlify.app/getting-started/#:~:text=You%20can%20bypass%20Yarn%20Switch
> +  postInstall = ''
> +    mv $out/bin/yarn-bin $out/bin/yarn

> at least while there's no tool calling the `yarn-bin` direcrly

In my opinion there shouldn't be, if needed we can easily switch to symlink. Thanks for approving!
