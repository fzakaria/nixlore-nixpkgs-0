From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial Categories implementation
Date: Fri, 25 Sep 2026 08:51:34 +0000
Message-ID: <559645.rc4102842530@nixpkgs.nixlore.dev>
In-Reply-To: <559645.patch.ca8c7e9ecbfc@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev> <559645.patch.ca8c7e9ecbfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645#discussion_r4102842530
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/categories.nix b/lib/categories.nix
> @@ -0,0 +1,2300 @@
> [...]
> +# either version 2 of the License, or (at your option) any later version
> +# (the latest version is usually available at
> +# https://www.gnu.org/licenses/gpl.html).
> +
> +{
> +  accessibility = {
> +    name = "Accessibility Support";
> +    description = ''

Should we rename these in some way to distinguish the facet `name` + `description` from the actual categories below? Or is it clear enough that `name` and `description` are "special"? Alternatively we could create a "base" attrset with `name` and `description`, then [`filterAttrs`](https://noogle.dev/f/lib/filterAttrs/) to remove them from `lib.categories` (only from the facets, not the categories).
