From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Sun, 26 Oct 2025 12:05:51 +0000
Message-ID: <437667.rc2463761050@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2462714926@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2462714926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2463761050
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -288,19 +325,17 @@ in
> [...]
> +            if dedicatedRuntimeDirectory then
> +              "anubis/${instanceName name}"
> +            else if instanceUsesUnixSockets instance then
> +              # `dedicatedRuntimeDirectory = false`: only one instance is configured with unix sockets, /run/anubis may still be used.
> +              # `anubis` will be deprecated eventually.
> +              [
> +                "anubis"
> +                "anubis/${instanceName name}"

You're right. I've modified the "dedicated runtime directory" predicate to check:
1. whether multiple instances are using unix sockets.
2. whether there's an instance using the new runtime directory prefix.
