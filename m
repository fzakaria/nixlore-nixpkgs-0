From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oauth2-proxy: require secrets be put in files
Date: Sat, 10 Jan 2026 22:55:07 +0000
Message-ID: <470783.rc2679049782@nixpkgs.nixlore.dev>
In-Reply-To: <470783.patch.0f7f3caa32a7@nixpkgs.nixlore.dev>
References: <470783@nixpkgs.nixlore.dev> <470783.patch.0f7f3caa32a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470783#discussion_r2679049782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
> @@ -595,14 +600,31 @@ in
> [...]
> +      {
> +        assertion = cfg.clientID != null || cfg.keyFile != null;
> +        message = "Either services.oauth2-proxy.clientID or services.oauth2-proxy.keyFile must be specified.";
> +      }
> +      {
> +        assertion = cfg.clientSecretFile != null || cfg.keyFile != null;
> +        message = "Either services.oauth2-proxy.clientSecretFile or services.oauth2-proxy.keyFile must be specified.";
> +      }

Some provider don't need this like sourcehut https://oauth2-proxy.github.io/oauth2-proxy/configuration/providers/sourcehut

Presumably they are using public clients.
