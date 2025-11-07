From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Fri, 07 Nov 2025 06:27:42 +0000
Message-ID: <455710.rc2501839035@nixpkgs.nixlore.dev>
In-Reply-To: <455710.rc2500591860@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev> <455710.rc2500591860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#discussion_r2501839035
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7284,6 +7284,8 @@ with pkgs;
>        }
>    );
>  
> +  libbluray-full = libbluray.variants.full;

I had something like that briefly in experimentation and it does "work", but it falls into the trap described here: https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md#package-variants

That is to say, overriding the default version to prefer the full version in an overlay would cause an infinite recursion. Avoiding this was goal number 3 in the comment above above. I can do it anyway, if you still want, in order to be compliant with what everyone else is doing.
