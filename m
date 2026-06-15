From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/run0: switch to run0-sudo-shim
Date: Mon, 15 Jun 2026 18:34:38 +0000
Message-ID: <531696.rc3415715653@nixpkgs.nixlore.dev>
In-Reply-To: <531696.patch.f52355045fd0@nixpkgs.nixlore.dev>
References: <531696@nixpkgs.nixlore.dev> <531696.patch.f52355045fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531696#discussion_r3415715653
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -58,7 +60,7 @@ in
>        assertions = [
>          {
>            assertion =
> -            cfg.enableSudoAlias -> (!config.security.sudo.enable && !config.security.sudo-rs.enable);
> +            cfg.sudo-shim.enable -> (!config.security.sudo.enable && !config.security.sudo-rs.enable);
>            message = "`security.run0.enableSudoAlias` cannot be enabled if `security.sudo` or `security.sudo-rs` are enabled.";

```suggestion
          message = "`security.run0.sudo-shim.enable` cannot be enabled if `security.sudo` or `security.sudo-rs` are enabled.";
```
i think this should be updated too? unless you intentionally kept the old name
