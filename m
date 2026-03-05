From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 20:15:05 +0000
Message-ID: <496047.rc2892053037@nixpkgs.nixlore.dev>
In-Reply-To: <496047.rc2891347073@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.rc2891347073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2892053037
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/kiwix-serve.nix b/nixos/modules/services/misc/kiwix-serve.nix
> @@ -0,0 +1,179 @@
> [...]
> +      {
> +        description = "ZIM file HTTP server";
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        script = ''
> +          ${startCommand} ${lib.optionalString (cfg.library != { }) ''"${mkLibrary cfg.library}"/*''}
> +        '';

Implemented in [17295ef..c29e910](https://github.com/NixOS/nixpkgs/compare/17295ef53dbcb9a48badc9cc59ec775d27d53922..c29e910a954959d4e5f7784110489b9163eefe8b)
