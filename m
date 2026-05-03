From: "shaunren" <shaunren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyauth: add enableUnixSocket option
Date: Sun, 03 May 2026 21:23:18 +0000
Message-ID: <516128.rc3178791848@nixpkgs.nixlore.dev>
In-Reply-To: <516128.patch.cdeb027c6969@nixpkgs.nixlore.dev>
References: <516128@nixpkgs.nixlore.dev> <516128.patch.cdeb027c6969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516128#discussion_r3178791848
X-GitHub-Login: shaunren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
> @@ -149,6 +159,15 @@ in
> [...]
> +    enableUnixSocket = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable a UNIX domain socket at `/run/tinyauth/tinyauth.sock`
> +        instead of listening on an IP address and port.
> +      '';
> +    };

`mkEnableOption` should work better here.
