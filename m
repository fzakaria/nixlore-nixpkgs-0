From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vinyl-cache_9: init at 9.0.0
Date: Wed, 22 Apr 2026 13:40:04 +0000
Message-ID: <510889.rc3124354186@nixpkgs.nixlore.dev>
In-Reply-To: <510889.patch.21318349b989@nixpkgs.nixlore.dev>
References: <510889@nixpkgs.nixlore.dev> <510889.patch.21318349b989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510889#discussion_r3124354186
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vinyl-cache/default.nix b/nixos/modules/services/web-servers/vinyl-cache/default.nix
> @@ -0,0 +1,247 @@
> [...]
> +          assertion = (hasPrefix "/" m.address) || (hasPrefix "@" m.address) -> m.port == null;
> +          message = "Listen ports must not be specified with UNIX sockets: ${builtins.toJSON m}";
> +        }
> +        {
> +          assertion = !(hasPrefix "/" m.address) -> m.user == null && m.group == null && m.mode == null;
> +          message = "Abstract UNIX sockets or IP sockets can not be used with user, group, and mode settings: ${builtins.toJSON m}";
> +        }
> +      ]) cfg.listen;

I suggest we add a pname assertion orthogonal to the one added to the varnish module.
