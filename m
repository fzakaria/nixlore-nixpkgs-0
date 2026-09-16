From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sub2api: init at 0.2.5
Date: Wed, 16 Sep 2026 06:13:45 +0000
Message-ID: <558711.rc4023015252@nixpkgs.nixlore.dev>
In-Reply-To: <558711.patch.24931943dee4@nixpkgs.nixlore.dev>
References: <558711@nixpkgs.nixlore.dev> <558711.patch.24931943dee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558711#discussion_r4023015252
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sub2api/package.nix b/pkgs/by-name/su/sub2api/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    cp -r resources $out/share/sub2api/
> +
> +    wrapProgram $out/bin/sub2api \
> +      --set-default PRICING_FALLBACK_FILE \
> +        "$out/share/sub2api/resources/model-pricing/model_prices_and_context_window.json"
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

Try nix-update here?  I think it can update subpackages (frontend).
