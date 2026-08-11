From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: init
Date: Tue, 11 Aug 2026 10:41:17 +0000
Message-ID: <511659.rc3757217454@nixpkgs.nixlore.dev>
In-Reply-To: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev> <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659#discussion_r3757217454
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,158 @@
> [...]
> +              description = "Accept connections on the specified port.";
> +            };
> +
> +            dir = lib.mkOption {
> +              type = lib.types.str;
> +              default = "/var/lib/kvrocks";
> +              description = "The DB will be written inside this directory.";
> +            };

If anyone changes this, it would be nice to have it automatically handled by `systemd-tmpfiles` and `BindPaths` to ensure that its available to the service.
