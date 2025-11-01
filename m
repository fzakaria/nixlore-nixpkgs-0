From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: warn about legacy runtime directory when necessary
Date: Sat, 01 Nov 2025 17:15:39 +0000
Message-ID: <457355.rc2483803614@nixpkgs.nixlore.dev>
In-Reply-To: <457355.patch.5dce07242bb3@nixpkgs.nixlore.dev>
References: <457355@nixpkgs.nixlore.dev> <457355.patch.5dce07242bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457355#discussion_r2483803614
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -25,14 +25,14 @@ let
> [...]
>      # Set when:
> -    # - Multiple instances are configured to use unix sockets.
> -    # - At least one instance uses the new runtime directory prefix: /run/anubis/anubis-<instance name>.
> -    lib.count instanceUsesUnixSockets (lib.attrValues enabledInstances) > 1
> -    || lib.any (attrs: instanceUsesDedicatedRuntimeDirectory attrs.name attrs.value) (
> +    # - Only one instance is configured with unix sockets.
> +    # - No instance uses the new runtime directory prefix: /run/anubis/anubis-<name>.
> +    lib.count instanceUsesUnixSockets (lib.attrValues enabledInstances) == 1

@alyssais: in the initial proposal the condition was `<= 1` but we actually want to use the legacy runtime directory when there's exactly 1 instance configured with the legacy runtime directory.
