From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ona-cli: init at 20260522.11804.0
Date: Tue, 09 Jun 2026 22:38:49 +0000
Message-ID: <529948.rc3384280961@nixpkgs.nixlore.dev>
In-Reply-To: <529948.patch.576f1b4a257e@nixpkgs.nixlore.dev>
References: <529948@nixpkgs.nixlore.dev> <529948.patch.576f1b4a257e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529948#discussion_r3384280961
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/ona-cli/package.nix b/pkgs/by-name/on/ona-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    runHook preInstallCheck
> +
> +    $out/bin/ona version --dont-check-latest | grep -F ${lib.escapeShellArg finalAttrs.version}
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  passthru.updateScript = ./update.py;

a python script almost certainly isn't necessary.

you can probably just do something similar to devin-cli https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/devin-cli/update.sh

very similar structure from first glance
