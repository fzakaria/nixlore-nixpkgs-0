From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Wed, 19 Aug 2026 21:53:03 +0000
Message-ID: <554009.rc3816992323@nixpkgs.nixlore.dev>
In-Reply-To: <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r3816992323
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,62 @@
> [...]
> +      environment.systemPackages = lib.mkIf cfg.enable (
> +        [
> +          cfg.package
> +        ]
> +        ++ cfg.plugins
> +      );
> +
> +      environment.variables = lib.mkIf (cfg.enable && cfg.plugins != [ ]) {

Would it hurt if we were to build this even if there are no plugins selected.

Also, would the root of this `symlinkJoin` be the right target for this variable? Wouldn't it need to point to a subfolder?
