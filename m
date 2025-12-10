From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: do not set server_host by default
Date: Wed, 10 Dec 2025 22:21:19 +0000
Message-ID: <469704.rc2608415679@nixpkgs.nixlore.dev>
In-Reply-To: <469704.patch.62ac81aaf9af@nixpkgs.nixlore.dev>
References: <469704@nixpkgs.nixlore.dev> <469704.patch.62ac81aaf9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469704#discussion_r2608415679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -618,6 +619,20 @@ in
> [...]
> +        assertion =
> +          let
> +            version = splitString "." cfg.package.version;
> +          in
> +          !(
> +            cfg.config.http ? server_host
> +            && ((lib.toIntBase10 (builtins.elemAt version 0)) >= 2026)
> +            && ((lib.toIntBase10 (builtins.elemAt version 1)) >= 06)

```suggestion
            && lib.versionAtLeast cfg.package.version "2026.6.0"
```
