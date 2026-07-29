From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: 0.4.5 -> 0.4.6; modernize
Date: Wed, 29 Jul 2026 23:19:59 +0000
Message-ID: <547238.c5124375239@nixpkgs.nixlore.dev>
In-Reply-To: <547238@nixpkgs.nixlore.dev>
References: <547238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547238#issuecomment-5124375239
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably just go with the `optionals` case, which makes it clear this is a list and drops the unnecessary empty one.

If formats like so:

```nix
  zigBuildFlags =
    lib.optionals withManpages [ "-Dman-pages" ] ++ lib.optionals xwaylandSupport [ "-Dxwayland" ];
```

If you really want the empty list, you can join the lines on a list with less than two items, and nixfmt will keep them. e.g.

``` nix
  zigBuildFlags =
    [ ]
    ++ lib.optionals withManpages [ "-Dman-pages" ]
    ++ lib.optionals xwaylandSupport [ "-Dxwayland" ];
```
