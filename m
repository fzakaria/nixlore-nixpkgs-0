From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Fri, 29 Aug 2025 19:57:17 +0000
Message-ID: <426687.rc2311053832@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311053832
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,175 @@
> [...]
> +        }";
> +      };
> +    };
> +  };
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ m0ustach3 ];
> +  };

```suggestion
  meta.maintainers = [ lib.maintainers.m0ustach3 ];
```

or

```suggestion
  meta.maintainers = with lib.maintainers; [
    m0ustach3
  ];
```

1. please drop unnecessary and/or uneccessarily wide usage of `with`
2. it's unlikely we'll use other `meta` options in a module. May as well simplify to `meta.maintainers` one-liner syntax.

See https://github.com/NixOS/nixpkgs/issues/208242 and https://nix.dev/guides/best-practices#with-scopes
