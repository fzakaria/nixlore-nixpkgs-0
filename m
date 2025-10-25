From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Sat, 25 Oct 2025 16:36:35 +0000
Message-ID: <437667.rc2462936550@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2462714926@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2462714926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2462936550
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

It's simpler this way and it's going to be removed eventually, so I don't think it's really worth extracting the runtime directory from the paths.
