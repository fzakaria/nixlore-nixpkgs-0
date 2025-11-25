From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Tue, 25 Nov 2025 12:08:45 +0000
Message-ID: <462287.rc2559759258@nixpkgs.nixlore.dev>
In-Reply-To: <462287.rc2537543495@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.rc2537543495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2559759258
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,232 @@
> [...]
> +      description = "LibreChat server user";
> +    };
> +
> +    users.groups.librechat = lib.mkIf (cfg.user == "librechat") { };
> +
> +    # TODO: can we get the port using nix? where is the port even defined, what if the user change it?
> +    services.librechat.env.MONGO_URI = lib.mkIf cfg.enableLocalDB "mongodb://localhost:27017";
> +    services.mongodb.enable = lib.mkIf cfg.enableLocalDB true;

> You wouldn't be able to detect it since it'd go in extraConfig under net.port

I'm sure it's possible by doing a regex match on `extraConfig`, but it seems quite fragile and I've seen other services hard-coding the default MongoDB port too, so probably we should stick to that too.

> How does this actually auth with mongo? is it using the localhost exception assuming it's the first to create a user?

IIUC this will not work if the user already has another MongoDB database?

The relevant upstream docs should be: https://www.librechat.ai/docs/configuration/mongodb/mongodb_auth#step-2-enabling-authentication-and-creating-a-user-with-readwrite-access

I'll try to look into it some time.
