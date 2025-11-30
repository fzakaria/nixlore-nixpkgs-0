From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosOptionsDoc: remove documentType arg
Date: Sun, 30 Nov 2025 19:00:05 +0000
Message-ID: <460247.rc2574552845@nixpkgs.nixlore.dev>
In-Reply-To: <460247.patch.296801341375@nixpkgs.nixlore.dev>
References: <460247@nixpkgs.nixlore.dev> <460247.patch.296801341375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460247#discussion_r2574552845
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -108,9 +107,10 @@
>    # instead of printing warnings for eg options with missing descriptions (which may be lost
>    # by nix build unless -L is given), emit errors instead and fail the build
>    warningsAreErrors ? true,
> -}:
> +}@args:
>  
> -let
> +lib.warnIf (args ? documentType)

`warnIf` expects a string after the condition. The string is the warning to print.

```suggestion
lib.warnIf (args ? documentType) "nixosOptionsDoc: the argument `documentType` is deprecated and will be removed in a future release. It was a no-op with no behavior and can be safely removed."
```
