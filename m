From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 17:46:47 +0000
Message-ID: <496047.rc2891385682@nixpkgs.nixlore.dev>
In-Reply-To: <496047.rc2891347073@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.rc2891347073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2891385682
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

Although actually, now that I think about it, I wonder if the wildcard could be avoided entirely by recreating the expansion in Nix?

Since we already know the path of the output directory and the names of all the files that it will contain, I imagine we could generate the list of paths instead and then directly use `ExecStart`
