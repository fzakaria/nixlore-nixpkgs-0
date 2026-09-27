From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Sun, 27 Sep 2026 12:43:26 +0000
Message-ID: <559742.rc4115372726@nixpkgs.nixlore.dev>
In-Reply-To: <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
References: <559742@nixpkgs.nixlore.dev> <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742#discussion_r4115372726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -67,6 +80,71 @@ in
> [...]
> +                  or set this to `lib.fakeHash` and build once:
> +                  the resulting error message reports the actual hash to replace it with.
> +                '';
> +              };
> +              installPaths = lib.mkOption {
> +                # A single directory name is upgraded to a one-element list; lists are merged by concatenation.
> +                type = lib.types.coercedTo (lib.types.strMatching "[A-Za-z0-9_-]+") lib.singleton (
> +                  lib.types.nonEmptyListOf (lib.types.strMatching "[A-Za-z0-9_-]+")

```suggestion
                type = with lib.types; coercedTo (strMatching "[A-Za-z0-9_-]+") lib.singleton (
                  nonEmptyListOf (strMatching "[A-Za-z0-9_-]+")
```
