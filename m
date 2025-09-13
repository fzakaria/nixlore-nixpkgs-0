From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move forAllSystems from flake.nix into lib
Date: Sat, 13 Sep 2025 20:39:09 +0000
Message-ID: <442438.c3288832462@nixpkgs.nixlore.dev>
In-Reply-To: <442438@nixpkgs.nixlore.dev>
References: <442438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442438#issuecomment-3288832462
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, that was a long read. The current issue seems to be NixOS/nix#3843.

All this discussion is about the next big solution. I would much rather go for incremental improvement.

Therefore I would like to add these or similar functions to `lib`:

```nix
{
      forFlakeExposedSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
      forFlakeExposedSystemsWithPackages =
        fn:
        forFlakeExposedSystems (
          system:
          fn {
            inherit system;
            pkgs = nixpkgs.legacyPackages.${system};
          }
        );
}
```

Later on we can expand that to have a creation function that is given a list of  systems to make this even more generic

1. They communicate clearly what they do, that they work with the flakeExposed list
2. Would remove many uses of the flake-utils package
3. Start to mend the split in the community between the part that advertises all platforms in their flake  and the part that advertises what they personally know works.
4. Reduces boilerplate in many many flakes that do not want to pull in flake-utils but still define these functions.

There are a lot of people arguing that flakes are still experimental and thus nothing that could help write them succinctly should be merged. Some arguments:
1. These functions are clearly useful in flakes, but by no means flake specific, not in name nor in what they do.
2. Flakes are by now a de facto standard, and by virtue of so much usage de facto stable. Whether we like it or not. Making it harder to write them is just hurting everyone.
3. When we want to change these interfaces, we can either do so very slowly with deprecation periods and backward compatible interfaces, or rediscover why the python two to three transition was so painful for all involved.

With these arguments I would like to get back to incremental improvement and follow the code and what it tells us. And right now it tells me that a lot of boilerplate code is in need of refactoring to make it shorter.

My proposal is probably not perfect, but it doesn't need to be as long as it allows much more code to be written more succinctly.
