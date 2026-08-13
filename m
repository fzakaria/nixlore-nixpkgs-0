From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 13 Aug 2026 04:43:53 +0000
Message-ID: <479909.rc3772489600@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752103244@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752103244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3772489600
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
> @@ -0,0 +1,164 @@
> [...]
> +  };
> +
> +  config =
> +    let
> +      cfg = config.services.ssh-tpm-agent;
> +      proxy-set = lib.stringLength cfg.userProxyPath > 0;
> +    in
> +    lib.mkIf cfg.enable {

I want to push back on this as a client with a TPM doesn't need to run openssh's server service, someone could use their TPM backed keys without having openssh enabled on their client, but their server would have openssh enabled.

Logic is that a client using `ssh` doesn't need the `openssh` server running to authenticate with the `ssh-tpm-agent`.
