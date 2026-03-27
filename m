From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Fri, 27 Mar 2026 14:10:57 +0000
Message-ID: <495256.rc3001238980@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r3001238980
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,138 @@
> [...]
> +      environment = cfg.settings;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "rsshub";
> +        Group = "rsshub";
> +        DynamicUser = true;
> +        DynamicGroup = true;

get the following warning when trying to start the service:

```
Mar 27 15:08:29 picloud systemd[1]: /etc/systemd/system/rsshub.service:15: Unknown key 'DynamicGroup' in section [Service], ignoring.
```
