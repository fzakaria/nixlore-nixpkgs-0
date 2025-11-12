From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchtorrent: avoid builtins.convertHash
Date: Wed, 12 Nov 2025 19:41:04 +0000
Message-ID: <460994.rc2519564787@nixpkgs.nixlore.dev>
In-Reply-To: <460994.patch.081f2178924e@nixpkgs.nixlore.dev>
References: <460994@nixpkgs.nixlore.dev> <460994.patch.081f2178924e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460994#discussion_r2519564787
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -62,17 +62,7 @@ let
> [...]
> -          hash = emptyDirectory.outputHash;
> -          toHashFormat = "sri";
> -          hashAlgo = emptyDirectory.outputHashAlgo;
> -        };
> -      }
> -      // args
> -    );
> +    args: fetchtorrent ({ hash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo="; } // args);

```suggestion
    # SRI hash of emptyDirectory output
    args: fetchtorrent ({ hash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo="; } // args);
```
