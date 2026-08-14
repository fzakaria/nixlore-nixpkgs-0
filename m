From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Fri, 14 Aug 2026 13:05:51 +0000
Message-ID: <548837.rc3783826963@nixpkgs.nixlore.dev>
In-Reply-To: <548837.rc3781921385@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.rc3781921385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3783826963
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
> @@ -0,0 +1,255 @@
> [...]
> +    ];
> +
> +    users.users.${dbName} = {
> +      isSystemUser = true;
> +      group = dbName;
> +      description = "SSTorytime service and database user";
> +    };
> +    users.groups.${dbName} = { };

At least for the default postgres setup, it logs in using the user on the socket. It's simpler this way.
