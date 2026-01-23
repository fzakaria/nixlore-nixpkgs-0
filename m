From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:11 +0000
Message-ID: <482922.rc2719660364@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660364
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -253,14 +631,57 @@ in
> [...]
> +      ) "services.komodo-periphery.allowedIps is deprecated, use inbound.allowedIps instead"
> +      ++ lib.optional (
> +        cfg.serverEnabled != null
> +      ) "services.komodo-periphery.serverEnabled is deprecated, use inbound.serverEnabled instead"
> +      ++ lib.optional (
> +        cfg.ssl.enable != true
> +        || cfg.ssl.keyFile != "${cfg.rootDirectory}/ssl/key.pem"
> +        || cfg.ssl.certFile != "${cfg.rootDirectory}/ssl/cert.pem"

The deprecation warning logic for SSL options has the same problem as the backward compatibility check. The condition will trigger a warning when `ssl.enable != true` (i.e., when it's false or its default true), OR when ssl.keyFile/certFile don't match their defaults.

This means:
1. If a user sets `ssl.enable = true` (the default), they'll get a deprecation warning
2. If a user doesn't touch the SSL options at all (using defaults), they'll get a deprecation warning

The logic should only warn when users have explicitly changed these old options from their defaults. However, since you can't distinguish between "explicitly set to default" vs "using implicit default" in Nix, this approach won't work correctly.

Consider only warning when the old options differ from the new options, or document that users should always use the new `inbound.ssl.*` options to avoid warnings.
```suggestion
        cfg.ssl.enable != cfg.inbound.ssl.enable
        || cfg.ssl.keyFile != cfg.inbound.ssl.keyFile
        || cfg.ssl.certFile != cfg.inbound.ssl.certFile
```
