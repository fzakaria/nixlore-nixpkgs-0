From: "rumlenordstroem" <rumlenordstroem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] memos: 0.25.3 -> 0.26.1
Date: Mon, 06 Apr 2026 11:24:58 +0000
Message-ID: <489384.rc3039193462@nixpkgs.nixlore.dev>
In-Reply-To: <489384.rc3004859464@nixpkgs.nixlore.dev>
References: <489384@nixpkgs.nixlore.dev> <489384.rc3004859464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489384#discussion_r3039193462
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -1,198 +1,182 @@
> [...]
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +        };
> +      };
> +    };
> +
>      users.users = lib.mkIf (cfg.user == "memos") {

Yeah, I believe the convention for service modules in nixpkgs is that the service module creates and uses a default user and group if there are none other specified. If you then want to use another user, then you are responsible for creating that user yourself. From my experience most of nixpkgs uses this convention and the convention the original memos module uses.
