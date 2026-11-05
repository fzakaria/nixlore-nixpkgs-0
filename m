From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Thu, 05 Nov 2026 23:51:15 +0000
Message-ID: <481455.rc4487438978@nixpkgs.nixlore.dev>
In-Reply-To: <481455.rc4482030004@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.rc4482030004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4487438978
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    "gui"
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $gui/bin
> +    mv $out/bin/cfait-gui $gui/bin/cfait-gui
> +    wrapProgram $gui/bin/cfait-gui \
> +      --prefix LD_LIBRARY_PATH : "${

Yes! The GUI uses [winit](https://github.com/rust-windowing/winit) which loads those dependencies using [dlopen](https://docs.rs/dlopen/latest/dlopen/). This means they are not referred to by absolute path in the resulting build output, causing them to be stripped.

Prior nixpkgs art usually uses `runtimeDependencies` for this specific problem, though this would also apply for the non-gui binary thus bring unecessary dependencies. I was not aware that patching the elf directly was an option, and a better one at that. Thanks for pointing it out, I implemented that and added an short comment about why it's needed.
