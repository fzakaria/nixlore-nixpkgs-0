From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosOptionsDoc: remove documentType arg
Date: Sun, 30 Nov 2025 19:04:32 +0000
Message-ID: <460247.rc2574563616@nixpkgs.nixlore.dev>
In-Reply-To: <460247.patch.296801341375@nixpkgs.nixlore.dev>
References: <460247@nixpkgs.nixlore.dev> <460247.patch.296801341375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460247#discussion_r2574563616
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -108,9 +107,10 @@
> [...]
>    # by nix build unless -L is given), emit errors instead and fail the build
>    warningsAreErrors ? true,
> -}:
> +}@args:
>  
> -let
> +lib.warnIf (args ? documentType)
> +(let

This fails treefmt. Formatting will indent everything within the parentheses, so we should try and avoid adding them here.

One way to do so would be to abuse an `assert` statement:

```nix
assert lib.warnIf (args ? documentType) "nixosOptionsDoc: the argument `documentType` is deprecated and will be removed in a future release. It was a no-op with no behavior and can be safely removed." true;
```

That assertion will never throw (as it's always `true`), but it prints a warning if the condition fails.
