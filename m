From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: do not set server_host by default
Date: Thu, 18 Dec 2025 19:46:03 +0000
Message-ID: <469704.rc2632423527@nixpkgs.nixlore.dev>
In-Reply-To: <469704.patch.62ac81aaf9af@nixpkgs.nixlore.dev>
References: <469704@nixpkgs.nixlore.dev> <469704.patch.62ac81aaf9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469704#discussion_r2632423527
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -406,14 +406,14 @@ in
> [...]
> +                example = [
> +                  "::1"
> +                  "127.0.0.1"
>                  ];
> -                example = "::1";
>                  description = ''
> -                  Only listen to incoming requests on specific IP/host. The default listed assumes support for IPv4 and IPv6.
> +                  Only listen to incoming requests on specific IP/host. The default is `null` not setting the option in Home-Assistant, listening on all available addresses.

```suggestion
                  Only listen to incoming requests on specific IP/host.
                  The option is unset by default, meaning that Home Assistant listens on all available addresses.
```
