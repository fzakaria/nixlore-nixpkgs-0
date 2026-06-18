From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 18 Jun 2026 12:03:43 +0000
Message-ID: <527821.rc3435602515@nixpkgs.nixlore.dev>
In-Reply-To: <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3435602515
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +              )
> +            );
> +          in
> +          [
> +            cfg.package
> +            envHash
> +          ]
> +          ++ configFiles;

Processing cfg.environment here should be redundant, same as anything that changes on in `ExecStart`, like `cfg.package`. In fact the only thing you need to trigger on is the rendered config file in the /nix/store, since you symlink it into /etc/iocaine/iocaine.json.
