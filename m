From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Sat, 25 Oct 2025 10:41:38 +0000
Message-ID: <437667.rc2462713202@nixpkgs.nixlore.dev>
In-Reply-To: <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2462713202
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -12,6 +12,22 @@ let
> [...]
> +
> +  instanceUsesUnixSockets = instance: lib.length (unixSocketAddrs instance.settings) > 0;
> +  dedicatedRuntimeDirectory =
> +    # Set when more than one instance uses unix sockets.
> +    # This is used to detect if the runtime `anubis` is allowed for backward compatibility.
> +    lib.foldl' (acc: hasUnixSockets: if hasUnixSockets then acc + 1 else acc) 0 (
> +      lib.map instanceUsesUnixSockets (lib.attrValues enabledInstances)
> +    ) > 1;

`lib.count instanceUsesUnixSockets (lib.attrValues enabledInstances) > 1`?
