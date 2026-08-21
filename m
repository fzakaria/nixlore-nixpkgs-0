From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Fri, 21 Aug 2026 18:00:54 +0000
Message-ID: <550771.rc3832522897@nixpkgs.nixlore.dev>
In-Reply-To: <550771.patch.993da1330864@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.patch.993da1330864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3832522897
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -38,30 +51,95 @@ in
> [...]
> +              float
> +              bool
> +              path
> +              package
> +            ]);
> +
> +          options = {
> +            PORT = lib.mkOption {

Since the port is now a declared option, you could consider adding a `openFirewall` option as well.

See for example https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/services/search/tika.nix
