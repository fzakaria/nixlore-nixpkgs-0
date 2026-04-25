From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veila: init at 0.4.0
Date: Sat, 25 Apr 2026 09:01:43 +0000
Message-ID: <511803.rc3141737280@nixpkgs.nixlore.dev>
In-Reply-To: <511803.rc3141736768@nixpkgs.nixlore.dev>
References: <511803@nixpkgs.nixlore.dev> <511803.rc3141736768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511803#discussion_r3141737280
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veila/package.nix b/pkgs/by-name/ve/veila/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    wrapProgram "$out/bin/veilad" \
> +      --set VEILA_ASSET_DIR "$out/share/veila" \
> +      --set VEILA_CURTAIN_BIN "$out/bin/veila-curtain"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {

Please avoid the `with lib;` pattern (See #208242). Instead, I recommend prefixing with `lib.` for what you need (e.g. `lib.licenses.*`, `lib.maintainers.*`).
