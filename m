From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Allow disallowed attrs to depend on other disallowed attrs
Date: Tue, 30 Jun 2026 13:55:37 +0000
Message-ID: <537051.rc3499271106@nixpkgs.nixlore.dev>
In-Reply-To: <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
References: <537051@nixpkgs.nixlore.dev> <537051.patch.bf80cf0f2e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537051#discussion_r3499271106
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -216,27 +216,37 @@ let
> [...]
> -          update =
> -            _:
> -            lib.getAttrFromPath attrs.attrPath fixedPoint.__internalBeforeInternallyDisallowedAttrPathsOverlay;
> -        }) config.attrPathsDisallowedForInternalUse)
> -        (removeAttrs fixedPoint [ "__internalBeforeInternallyDisallowedAttrPathsOverlay" ]);
> +      # To prevent these attributes from causing CI failures we remove them entirely.
> +      # These attrs are still evaluated but in a different way, see ci/eval/default.nix
> +      removeInternallyDisallowedAttrPaths fixedPoint;

I'm slightly confused why we're going from "re-add the original attrs" to "remove the abort-stub attrs".

```diff
- # See also ./default.nix, where these attributes are added back again so they're still checked by CI
+ # See also ./default.nix, which removes these attributes entirely from the end result
```

Won't that mean that CI does not eval the original attrs?
