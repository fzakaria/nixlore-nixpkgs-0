From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 10 Aug 2025 10:41:24 +0000
Message-ID: <428076.rc2265223879@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2265011529@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2265011529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265223879
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -110,8 +104,7 @@ rec {
>    parse = pkgs.lib.recurseIntoAttrs {
>      latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
>      lix = pkgs.callPackage ./parse.nix { nix = pkgs.lix; };
> -    # TODO: Raise nixVersions.minimum to 2.24 and flip back to it.
> -    minimum = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_24; };
> +    nix_2_24 = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.nix_2_24; };

> Could we have a "TODO test the minimum version (2.18)" style comment?

Since I don't agree with that TODO in this form, I'd rather not. I could add something like "TODO: Decide whether to test the minimum version..." etc, but even then I don't quite agree with it: As said earlier, I think the *concept* of "minimum version" doesn't make sense anymore.

Thus, I think these kinds of TODOs / comments should be discussed as part of the follow up about minimum version in general. We certainly still have the reference of this PR and we can easily look up the places to consider that way.
