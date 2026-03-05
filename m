From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 17:35:30 +0000
Message-ID: <496047.rc2891347073@nixpkgs.nixlore.dev>
In-Reply-To: <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.patch.8c6fb9a75252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2891347073
X-GitHub-Login: uninsane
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

`script` is only needed when executing multiple commands. since this is only a single command, it can be specified as `serviceConfig.ExecStart = "${startCommand} ...";`. this is a bit easier to manage as sysadmin, since it surfaces the actual `kiwix-serve` command directly in `systemctl cat kiwix-serve` or `systemctl edit --runtime kiwix-serve` etc.
