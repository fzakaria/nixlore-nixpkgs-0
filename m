From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: fix build with GCC 15 and C++20
Date: Wed, 07 Jan 2026 22:19:49 +0000
Message-ID: <477756.c3721056127@nixpkgs.nixlore.dev>
In-Reply-To: <477756@nixpkgs.nixlore.dev>
References: <477756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477756#issuecomment-3721056127
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lemon-graph` doesn't appear to be broken:

```shellSession
$ hydra-check lemon-graph
Build Status for nixpkgs.lemon-graph.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.lemon-graph.x86_64-linux
✔           lemon-graph-1.3.1  2025-12-31  https://hydra.nixos.org/build/317865215
✔           lemon-graph-1.3.1  2025-11-23  https://hydra.nixos.org/build/314192137
✔           lemon-graph-1.3.1  2025-11-13  https://hydra.nixos.org/build/313176240
✔           lemon-graph-1.3.1  2025-10-21  https://hydra.nixos.org/build/310404901
✔           lemon-graph-1.3.1  2025-10-07  https://hydra.nixos.org/build/309254064
✖ (Failed)  lemon-graph-1.3.1  2025-10-05  https://hydra.nixos.org/build/308844417
✔           lemon-graph-1.3.1  2025-09-11  https://hydra.nixos.org/build/306922703
✔           lemon-graph-1.3.1  2025-08-25  https://hydra.nixos.org/build/305602029
✔           lemon-graph-1.3.1  2025-07-27  https://hydra.nixos.org/build/303380753
✔           lemon-graph-1.3.1  2025-07-14  https://hydra.nixos.org/build/302408273
```

And I can indeed build it from the latest master:

```shellSession
nix build github:nixos/nixpkgs/master#lemon-graph -L
```

>     * Fix 'std::iterator' deprecation warnings by defining iterator traits explicitly.
> 
>     * Fix 'std::allocator::construct' removal in C++20 using std::allocator_traits.
> 
>     * Resolve uninitialized variable warnings in dim2::Point.
> 
>     * Add [[fallthrough]] attributes to intentional switch case transitions.

If these are just warnings, I think we can probably ignore them for now since they don't appear to be breaking the build.
