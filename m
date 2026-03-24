From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Tue, 24 Mar 2026 05:15:53 +0000
Message-ID: <490230.rc2979049323@nixpkgs.nixlore.dev>
In-Reply-To: <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r2979049323
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/playwright-cli --version >/dev/null
> +
> +    runHook postInstallCheck
> +  '';

please use `versionCheckHook` instead

https://nixos.org/manual/nixpkgs/stable/#versioncheckhook
