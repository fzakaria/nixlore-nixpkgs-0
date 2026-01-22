From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 03:02:24 +0000
Message-ID: <482512.rc2715127253@nixpkgs.nixlore.dev>
In-Reply-To: <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2715127253
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
> +        description = ''
> +          Path to traefik's static configuration to use.
> +          ::: {.note}
> +          Using this option has precedence over {option}`services.traefik.static.settings`
> +          :::
> +        '';
> +      };
> +      settings = mkOption {

One of the things on the list from #437073 was to verify the Traefik schema like what the `udev` module does - not sure where the best place to apply this is, but I don't think it has to be visible in a read-only option. I looked through the traefik github and they actually mention schemastore: https://github.com/traefik/traefik/blob/94eba471f19034627e94bdea3e2dd79d24de1af1/docs/content/getting-started/faq.md?plain=1#L219-L222

It's probably safe to use https://www.schemastore.org/traefik-v3.json then, but there doesn't seem to be a stable URL that won't spout hash mismatch errors if the schema gets updated. Not sure how to go about that.

The dynamic file provider is also available: https://www.schemastore.org/traefik-v3-file-provider.json
