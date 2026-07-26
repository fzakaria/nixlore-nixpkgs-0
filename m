From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitlab: 18.11.7 -> 19.0.4
Date: Sun, 26 Jul 2026 17:24:34 +0000
Message-ID: <535595.rc3653024663@nixpkgs.nixlore.dev>
In-Reply-To: <535595.rc3650152034@nixpkgs.nixlore.dev>
References: <535595@nixpkgs.nixlore.dev> <535595.rc3650152034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535595#discussion_r3653024663
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab/container-registry.nix b/nixos/modules/services/misc/gitlab/container-registry.nix
> @@ -0,0 +1,354 @@
> [...]
> +    redisUrl = lib.mkOption {
> +      type = lib.types.str;
> +      default = "localhost:6379";
> +      description = "Set redis host and port.";
> +    };
> +
> +    redisPassword = lib.mkOption {
> +      type = lib.types.str;

This is already how this is done in `services.dockerRegistry`. We honestly need to get this PR out to fix secure vulnerabilities that will surely come.

I don't see something obvious in the docs / code that reading from a file is supported.
