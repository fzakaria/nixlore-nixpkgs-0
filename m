From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Sun, 19 Jul 2026 00:43:48 +0000
Message-ID: <445238.rc3609512162@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r3609512162
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      cp package*.json $out/share
> +      cp -r node_modules $out/share
> +
> +      runHook postinstall
> +    '';
> +  };
> +in
> +stdenvNoCC.mkDerivation {

This is a pain to override the `src`/`version` if needed. How do you feel about promoting the `wanderer` derivation above to be the "main" derivation, and then build `wanderer-web` with `finalAttrs.src`? Kinda like `immich` and `immich-web`
