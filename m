From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Sat, 22 Nov 2025 19:45:49 +0000
Message-ID: <462287.rc2553323302@nixpkgs.nixlore.dev>
In-Reply-To: <462287.rc2551203366@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.rc2551203366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2553323302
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

> I started working on it but it's not functional yet, will get back to this in a few hours.

This was caused by a typo, I gave it an invalid port number.

However ferretdb itself is not working (yet) for librechat: `findAndModify: support for field "fields" with value &{map[_id:1] [{1 _id}] false 0} is not implemented yet`

I think this should be good after a version bump, I saw some `findAndModify` tests upstream.

For now I'll revert the mongodb -> ferretdb change until it is resolved (https://github.com/NixOS/nixpkgs/issues/436486).

Later it could be useful as a starting point when we can use ferretdb: 9cece9d78214
