From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Mon, 15 Jun 2026 13:25:54 +0000
Message-ID: <531707.rc3413803826@nixpkgs.nixlore.dev>
In-Reply-To: <531707.patch.29770ccadbdc@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev> <531707.patch.29770ccadbdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#discussion_r3413803826
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitprovider/default.nix b/pkgs/build-support/fetchgitprovider/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +                    "${functionName} requires one of either `rev` or `tag` to be provided (not both)."
> +                    fetchgit.getRevWithTag
> +                    {
> +                      inherit (finalAttrs) tag;
> +                      rev = finalAttrs.revCustom;
> +                    };
> +                revCustom = rev;
> +              }

I expected this in both paths; now, the other one silently fetches HEAD if neither `rev` nor `tag` is specified.
