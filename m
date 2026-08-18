From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 07:00:19 +0000
Message-ID: <552984.rc3801744815@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3801744815
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,171 @@
> [...]
> +        MemoryDenyWriteExecute = false;
> +      };
> +    };
> +
> +    users.users = lib.mkIf (cfg.user == "aurral") {
> +      aurral = {
> +        group = cfg.group;
> +        uid = config.ids.uids.aurral;

This probably does not eval, since no such id exists in `nixos/modules/misc/ids.nix`. Also, I think we're moving away from using these for the most part. A lot of new modules that make use of users leave this to be automatically set on creation.

Have you tried running the service with `DynamicUser` instead?

Also, maybe it would be a good idea to add a small nixos test, if only to make sure that the module evals correctly?
