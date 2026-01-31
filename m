From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-zpm: init at 6.0.0-rc.13
Date: Sat, 31 Jan 2026 12:24:32 +0000
Message-ID: <485402.rc2749499658@nixpkgs.nixlore.dev>
In-Reply-To: <485402.rc2747438955@nixpkgs.nixlore.dev>
References: <485402@nixpkgs.nixlore.dev> <485402.rc2747438955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485402#discussion_r2749499658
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

This is from the link I left in the comment in the code:

> ## Self-managed binaries
> Our [release tarballs](https://github.com/yarnpkg/zpm/releases) all provide two binaries:
> - `yarn` is the [Yarn Switch](https://yarn6.netlify.app/concepts/switch) binary, which adds support for reading the packageManager field.
>
> - `yarn-bin` is the “true” binary, containing all commands such as `yarn install`, `yarn add`, etc.
>
> You can bypass Yarn Switch by extracting the `yarn-bin` binary somewhere into your `$PATH` and renaming it into yarn.
>

This is what they currently distribute in their assets in https://github.com/yarnpkg/zpm/releases/tag/v6.0.0-rc.13:
https://github.com/user-attachments/assets/6e46d6a2-62ed-468d-9d17-a071a32218f5

I agree with @aduh95. I am also a user of Yarn and this Yarn Switch tool is completely unnecessary as I use Nix to manage all my tools. Yarn Switch is basically a version manager for Yarn which installs actual Yarn in the home folder. I'm basically "bypassing" Yarn Switch as per their instructions from the link.
