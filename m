From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:12 +0000
Message-ID: <482922.rc2719660418@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660418
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -10,103 +10,228 @@ let
> [...]
> +      actualPort = if usingOldPort then cfg.port else cfg.inbound.port;
> +      actualBindIp = if usingOldBindIp then cfg.bindIp else cfg.inbound.bindIp;
> +      actualAllowedIps = if usingOldAllowedIps then cfg.allowedIps else cfg.inbound.allowedIps;
> +      actualSslEnable = if usingOldSsl then cfg.ssl.enable else cfg.inbound.ssl.enable;
> +      actualSslKeyFile = if usingOldSsl then cfg.ssl.keyFile else cfg.inbound.ssl.keyFile;
> +      actualSslCertFile = if usingOldSsl then cfg.ssl.certFile else cfg.inbound.ssl.certFile;
> +      actualServerEnabled =
> +        if usingOldServerEnabled then cfg.serverEnabled else cfg.inbound.serverEnabled;

The backward compatibility check for `usingOldSsl` has incorrect logic. It will be `true` when the old options match their defaults (ssl.enable=true, ssl.keyFile and ssl.certFile at their default paths), which is the opposite of what's intended. 

The condition `cfg.ssl.enable != true || cfg.ssl.keyFile != ... || cfg.ssl.certFile != ...` will be true when ANY of these don't match defaults, but you want it to be true when ANY of these were explicitly set differently from defaults.

However, there's a deeper issue: since both old and new options have the same defaults, you can't distinguish between "user set old option to default value" vs "user didn't set anything". This logic will incorrectly prefer old options even when users are using new options with their default values.

Consider tracking whether options were explicitly set, or using a simpler approach where new options take precedence when both are at defaults.
