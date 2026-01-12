From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librttopo: change src to gitlab mirror
Date: Mon, 12 Jan 2026 09:56:39 +0000
Message-ID: <478160.c3737722810@nixpkgs.nixlore.dev>
In-Reply-To: <478160@nixpkgs.nixlore.dev>
References: <478160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478160#issuecomment-3737722810
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra will not have issues with this because it grabs the source from cache.nixos.org instead of refetching it.

This is still an issue on my end (I just tried it again and get the same 404). To confirm: does the src build for you? E.g. does something like the following pass?

```sh
# this will succeed because if you have any substituter set up
# it will pull the attribute from the substituter. The point of it is to pull in dependencies of the src from the cache
# like the fetcher
nix-build --expr '
      let
        pkgs = import $ABSOLUTE_PATH_TO_LOCAL_CHECKOUT_OF_NIXPKGS { };
      in
      pkgs.librttopo.src
    '
    
# then once the deps are in the local nix store
# force the attribute to be refetched
nix-build --expr '
      let
        pkgs = import $ABSOLUTE_PATH_TO_LOCAL_CHECKOUT_OF_NIXPKGS { };
      in
      pkgs.librttopo.src
    ' --check
# this should fail
    
 
 ```
