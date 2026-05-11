From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Mon, 11 May 2026 09:02:00 +0000
Message-ID: <518860.rc3217552345@nixpkgs.nixlore.dev>
In-Reply-To: <518860.patch.608690995f21@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.patch.608690995f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3217552345
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -46,7 +46,29 @@ in
> [...]
> +          service manager. Entries set to `null` are unset (matching the NixOS
> +          systemd `environment` semantics).
> +
> +          Values appear in the rendered unit and may be world-readable. For
> +          secret values, use {option}`process.environmentFile` instead.
> +        '';
> +      };
> +      environmentFile = lib.mkOption {

not sure environmenFile is general enough that I would put it in the process interface? It feels a bit too much systemd shaped for my taste. also merging becomes complicated between environment and environmentFile? what would happen if both set PATH? in the case of systemd we would depend on whatever they set, but for other users of this interface they have now support that same logic or risk breaking the service?
