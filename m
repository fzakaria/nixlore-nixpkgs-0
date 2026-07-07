From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/automx2: multi-domain support, service improvements, configurability - Rebased
Date: Tue, 07 Jul 2026 19:04:12 +0000
Message-ID: <458518.rc3538980831@nixpkgs.nixlore.dev>
In-Reply-To: <458518.patch.a3f573a48125@nixpkgs.nixlore.dev>
References: <458518@nixpkgs.nixlore.dev> <458518.patch.a3f573a48125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458518#discussion_r3538980831
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
> @@ -8,6 +8,64 @@
> [...]
> +        false
> +      else if builtins.length x < 1 then
> +        false
> +      else if !lib.all (item: imapSmtpServerType.check item || davServerType.check item) x then
> +        false
> +      else
> +        true;
> +  };

This pattern is documentation-unfriendly. The sub-options won't show in either the NixOS Manual or search.nixos.org

Please consider switching to `submodule` plus additional checks according to the `type` configuration value.
