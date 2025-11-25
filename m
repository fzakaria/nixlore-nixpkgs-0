From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Tue, 25 Nov 2025 12:01:56 +0000
Message-ID: <462287.rc2559739352@nixpkgs.nixlore.dev>
In-Reply-To: <462287.rc2551203366@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.rc2551203366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2559739352
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,232 @@
> [...]
> +      group = "librechat";
> +      description = "LibreChat server user";
> +    };
> +
> +    users.groups.librechat = lib.mkIf (cfg.user == "librechat") { };
> +
> +    # TODO: can we get the port using nix? where is the port even defined, what if the user change it?
> +    services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017";

Yes, I've been following your work related to this recently, I wish you the best and I'll be sure to switch use FerretDB once LibreChat works with it :)

I don't know much about postgres extensions, so I can't help with those issues or reviews.
