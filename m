From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Mon, 10 Aug 2026 17:51:06 +0000
Message-ID: <479909.rc3751996582@nixpkgs.nixlore.dev>
In-Reply-To: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3751996582
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
> @@ -0,0 +1,164 @@
> [...]
> +      description = ''
> +        Location of the ssh-tpm-agent socket.
> +      '';
> +    };
> +
> +    userProxyPath = lib.mkOption {
> +      type = lib.types.str;
> +      default = if config.services.gnome.gnome-keyring.enable then "keyring/ssh" else "";

This needs a `defaultText` to render correctly in the docs
