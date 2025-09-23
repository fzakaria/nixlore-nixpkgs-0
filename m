From: "Vortriz" <Vortriz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Tue, 23 Sep 2025 03:28:18 +0000
Message-ID: <445298.c3322262156@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3322262156
X-GitHub-Login: Vortriz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I am trying to figure out how to make Pluto work with this, since it by default tries to use its own package manager. I sort of circumvented that by providing the nix store path to `Pkg.activate`:

```julia
# inside a Pluto cell
begin
    import Pkg
    Pkg.activate("/nix/store/cjskymqci634gpfaz050zfwibzkv4s52-julia-depot/project")
    using Plots
end
```

This works but it's quite hacky.

I understand that this particular thing is not relevant to this issue but I am quite unsure where to report this compatibility problem. I can close this thread if you deem so.
