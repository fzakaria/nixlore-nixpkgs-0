From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kiwix-serve: init module
Date: Thu, 05 Mar 2026 17:37:25 +0000
Message-ID: <496047.rc2891353540@nixpkgs.nixlore.dev>
In-Reply-To: <496047.rc2891347073@nixpkgs.nixlore.dev>
References: <496047@nixpkgs.nixlore.dev> <496047.rc2891347073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496047#discussion_r2891353540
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

oh, unless `script` is what lets the wildcard expansion work here? dismiss my comment if so -- i don't know whether `ExecStart` expands wildcards or not.
