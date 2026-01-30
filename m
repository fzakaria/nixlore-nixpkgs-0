From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: init at 6.0.0-rc.13
Date: Fri, 30 Jan 2026 18:56:07 +0000
Message-ID: <485402.rc2747558435@nixpkgs.nixlore.dev>
In-Reply-To: <485402.rc2747438955@nixpkgs.nixlore.dev>
References: <485402@nixpkgs.nixlore.dev> <485402.rc2747438955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485402#discussion_r2747558435
X-GitHub-Login: aduh95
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

I don't think users will expect to have a `yarn-bin` on their path, `mv` avoids that
