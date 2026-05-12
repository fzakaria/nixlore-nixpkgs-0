From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: fix finalAttrs compatibility
Date: Tue, 12 May 2026 19:46:20 +0000
Message-ID: <519440.rc3229289816@nixpkgs.nixlore.dev>
In-Reply-To: <519440.rc3228225198@nixpkgs.nixlore.dev>
References: <519440@nixpkgs.nixlore.dev> <519440.rc3228225198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519440#discussion_r3229289816
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix
> @@ -219,50 +219,54 @@ rec {
> [...]
> +        inherit (unresholved) version;
>          buildInputs = [ resholve ];
>          disallowedReferences = [ resholve ];
>  
> -        # retain a reference to the base
>          passthru = unresholved.passthru // {
> +          # retain a reference to the base
>            unresholved = unresholved;

It probably shouldn't be entirely unavailable. Inclined to leave as-is for now. Can always follow up.

I was thinking more about retaining more freedom to iterate on implementation details, but your comment in other thread made it clear I was complicating it without actually achieving that anyways.
