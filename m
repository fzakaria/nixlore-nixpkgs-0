From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Mon, 01 Sep 2025 12:12:25 +0000
Message-ID: <437667.rc2313785717@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2313135055@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2313135055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2313785717
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -245,6 +263,25 @@ in
>    };
> 
>    config = lib.mkIf (enabledInstances != { }) {
> +    warnings = [
> +      "RuntimeDirectory is going to be migrated from `anubis` to `anubis/anubis-<instance name>`, update BIND and METRICS_BIND to /run/anubis/anubis-<instance name>"
> +    ];

Looks like there's `lib.trivial.release`, which will return "25.05" as string on stable, and "25.11" on unstable. Not really sure how to do the comparison, though; maybe string matching?

https://github.com/NixOS/nixpkgs/blob/41d292bfc37309790f70f4c120b79280ce40af16/lib/trivial.nix#L395
