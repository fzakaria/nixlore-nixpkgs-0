From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Wed, 22 Oct 2025 17:25:38 +0000
Message-ID: <451977.rc2452806968@nixpkgs.nixlore.dev>
In-Reply-To: <451977.rc2449916129@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.rc2449916129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2452806968
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,176 @@
> [...]
> +      type = types.str;
> +      example = "https://immich.example.com";
> +      description = ''
> +        URL of the Immich instance. Must include a port if one is needed.
> +      '';
> +    };
> +
> +    immichApiKeyFile = mkOption {

[immich-kiosk v0.26.x](https://github.com/damongolding/immich-kiosk/releases/tag/v0.26.1) (currently can't build it due to the Go 1.25.3 dep) gained support for supplying secrets via systemd credentials directly, so we should probably prefer that
