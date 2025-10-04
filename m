From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] lib.types.mkOptionType: add support for extensibility
Date: Sat, 04 Oct 2025 09:16:53 +0000
Message-ID: <447536.rc2403870879@nixpkgs.nixlore.dev>
In-Reply-To: <447536.rc2403277192@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev> <447536.rc2403277192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536#discussion_r2403870879
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -160,118 +163,180 @@ let
> [...]
> +            # If null, the type isn't deprecated
> +            deprecationMessage ? null,
> +            # The types that occur in the definition of this type. This is used to
> +            # issue deprecation warnings recursively. Can also be used to reuse
> +            # nested types
> +            nestedTypes ? { },
> +            __uncall__,
> +            ...

As I mentioned above, this is an internal feature. Here, it actually appeared more indirectly: https://github.com/NixOS/nixpkgs/blob/fb77660b00e660ef39199808b32067f986fbdf6c/lib/types.nix#L331-L335
