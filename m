From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: init at 0.1.8
Date: Thu, 05 Feb 2026 16:06:35 +0000
Message-ID: <486700.rc2769951711@nixpkgs.nixlore.dev>
In-Reply-To: <486700.patch.ca61733a2ecd@nixpkgs.nixlore.dev>
References: <486700@nixpkgs.nixlore.dev> <486700.patch.ca61733a2ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486700#discussion_r2769951711
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd tirith \
> +      --bash <("$out/bin/tirith" completions bash) \
> +      --zsh <("$out/bin/tirith" completions zsh) \
> +      --fish <("$out/bin/tirith" completions fish)
> +  '';
> +

could you add a versionCheckHook?
