From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 03:55:13 +0000
Message-ID: <496047.rc2887435493@nixpkgs.nixlore.dev>
In-Reply-To: <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2887435493
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/kiwix-serve.nix b/nixos/modules/services/misc/kiwix-serve.nix
> @@ -0,0 +1,173 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +
> +        script = ''
> +          ${startCommand} ${lib.optionalString (cfg.library != null) ''"${mkLibrary cfg.library}"/*''}
> +        '';
> +
> +        serviceConfig = {
> +          Type = "simple";

According to `systemd.service(5)`, "exec" is preferred.
