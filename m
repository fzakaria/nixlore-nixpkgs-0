From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: CairoMakie can't be successfully installed with nix-packaged julia on linux.
Date: Tue, 10 Feb 2026 08:48:56 +0000
Message-ID: <488756.c3876219671@nixpkgs.nixlore.dev>
In-Reply-To: <488756@nixpkgs.nixlore.dev>
References: <488756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488756#issuecomment-3876219671
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also built successfully on the latest flake based `nixos-unstable` via nix-shell from the top post with the above mentioned warning (seems like CairoMakie.jl tries to fetch prebuilt binary which fails during nix build as it doesn't have network), this produced graph in the browser
```
using CairoMakie
CairoMakie.activate!()
fig = scatterlines(1:10, 1:10)
```

I also read the logs and Julia version there is 1.12.1 (update merged 2 weeks ago) and the upstream issue has similar error https://github.com/MakieOrg/Makie.jl/issues/5496
