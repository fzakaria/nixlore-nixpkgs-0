From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comlink 6: init at 1.0.3
Date: Mon, 16 Nov 2026 12:08:13 +0000
Message-ID: <588955.rc4585511653@nixpkgs.nixlore.dev>
In-Reply-To: <588955.patch.1c85a84d6626@nixpkgs.nixlore.dev>
References: <588955@nixpkgs.nixlore.dev> <588955.patch.1c85a84d6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588955#discussion_r4585511653
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commlink_6/package.nix b/pkgs/by-name/co/commlink_6/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    mkdir -p "$out/bin"
> +    ln -s "$out/opt/commlink6-updater/bin/Commlink6 Updater" "$out/bin/commlink6-updater"
> +
> +    makeWrapper "$out/bin/commlink6-updater" "$out/bin/commlink6-updater-wrapped" "''${makeWrapperArgs[@]}"
> +    mv "$out/bin/commlink6-updater-wrapped" "$out/bin/commlink6-updater"
> +    runHook postInstall
> +  '';
> +

Please add a version check hook
