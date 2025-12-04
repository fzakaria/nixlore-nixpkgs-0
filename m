From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: backport upstream fix for reproducible builds
Date: Thu, 04 Dec 2025 10:30:19 +0000
Message-ID: <463382.rc2588454156@nixpkgs.nixlore.dev>
In-Reply-To: <463382.patch.ef4136c4f523@nixpkgs.nixlore.dev>
References: <463382@nixpkgs.nixlore.dev> <463382.patch.ef4136c4f523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463382#discussion_r2588454156
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -310,6 +310,13 @@ effectiveStdenv.mkDerivation {
> [...]
>      })
> +    # Backport upstream fix for reproducible builds
> +    # https://github.com/opencv/opencv/pull/27962
> +    (fetchpatch {
> +      name = "support-reproducible-builds.patch";
> +      url = "https://github.com/opencv/opencv/commit/7224bced8bff9d16d5e869d44f90f95ad8fdfe25.patch";
> +      hash = "sha256-5HH516lqGwB1dXOe1LO7laphAKRoZyK85q4jKXwq/c8=";
> +    })

I'm getting a hash mismatch here 🤔

```suggestion
    (fetchpatch {
      name = "support-reproducible-builds.patch";
      url = "https://github.com/opencv/opencv/commit/7224bced8bff9d16d5e869d44f90f95ad8fdfe25.patch";
      hash = "sha256-DIlTQaIVWpPgJgPktY+0vd3BWJoS38YZn5aFS7DqsNM=";
    })
```
