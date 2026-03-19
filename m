From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Thu, 19 Mar 2026 18:47:23 +0000
Message-ID: <491160.rc2962047313@nixpkgs.nixlore.dev>
In-Reply-To: <491160.rc2836716554@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.rc2836716554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2962047313
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -165,7 +163,8 @@ let
>          '';
>          maintainers = with lib.maintainers; [ illustris ];
>          platforms = lib.attrNames platformAttrs;
> -      } (lib.attrByPath [ stdenv.system "meta" ] { } platformAttrs);
> +      }
> +      // (lib.attrByPath [ stdenv.system "meta" ] { } platformAttrs);

Good catch, you're right. None of the three callers pass a meta attribute inside platformAttrs, so the attrByPath always returns {} and the merge is a no-op. I've dropped it.
