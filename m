From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vinyl-cache_9: init at 9.0.0
Date: Fri, 24 Apr 2026 09:36:44 +0000
Message-ID: <510889.rc3136796040@nixpkgs.nixlore.dev>
In-Reply-To: <510889.rc3124354186@nixpkgs.nixlore.dev>
References: <510889@nixpkgs.nixlore.dev> <510889.rc3124354186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510889#discussion_r3136796040
X-GitHub-Login: leona-ya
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

done.
