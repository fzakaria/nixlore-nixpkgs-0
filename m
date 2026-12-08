From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 09:20:38 +0000
Message-ID: <598551.rc4838489376@nixpkgs.nixlore.dev>
In-Reply-To: <598551.patch.462700400d1c@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.patch.462700400d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4838489376
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208092038.15dpuLos701kwKdfOmLde1y5oubfY894OCGB7N-GZfk@z>

> diff --git a/pkgs/by-name/vk/vkd3d-proton/sources.nix b/pkgs/by-name/vk/vkd3d-proton/sources.nix
> @@ -17,21 +17,18 @@
> [...]
>            # guarantees whatsoever).
> -          # Then, in order to enhance reproducibility, what we will do here is:
> -          #
> -          # - Execute the desired Git commands;
> -          # - Save the obtained info into files;
> -          # - Remove `.git` afterwards.
> -          #
> +          # Plase these Git commands inside postCheckout and don't leave `.git`.

Typo: "Plase" -> "Place"
