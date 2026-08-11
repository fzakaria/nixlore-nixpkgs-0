From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 10:44:48 +0000
Message-ID: <511659.rc3757240615@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3757240615
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,158 @@
> [...]
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = "Whether to open the firewall for the kvrocks port.";
> +      };
> +    };
> +  };
> +

It would've been nice to add support for a [backup](https://kvrocks.apache.org/docs/backup) timer of some sort, but it's completely optional, can also be added later. If you're up to the task, you can look to [postgresql](https://github.com/NixOS/nixpkgs/blob/91067fe818edc66e685fd6cf517b9bd886409992/nixos/modules/services/backup/postgresql-backup.nix#L9) or [mysql](https://github.com/NixOS/nixpkgs/blob/91067fe818edc66e685fd6cf517b9bd886409992/nixos/modules/services/backup/mysql-backup.nix) for reference.
