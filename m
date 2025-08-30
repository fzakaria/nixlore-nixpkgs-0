From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash-clipboard: init at 0.4.0; init module
Date: Sat, 30 Aug 2025 21:59:32 +0000
Message-ID: <438722.rc2312127197@nixpkgs.nixlore.dev>
In-Reply-To: <438722.rc2312126017@nixpkgs.nixlore.dev>
References: <438722@nixpkgs.nixlore.dev> <438722.rc2312126017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438722#discussion_r2312127197
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-clipboard.nix b/nixos/modules/services/misc/stash-clipboard.nix
> @@ -0,0 +1,59 @@
> [...]
> +      enable = true;
> +      description = "Stash clipboard manager daemon";
> +      wantedBy = [ "graphical-session.target" ];
> +      after = [ "graphical-session.target" ];
> +      serviceConfig = {
> +        ExecStart = "${getExe cfg.package} ${cfg.flags} watch";
> +        Restart = "always";
> +      };

~~the service for the "other" stash is also called `stash.service`. Won't this conflict if we use the vendored one?~~

edit: see below
