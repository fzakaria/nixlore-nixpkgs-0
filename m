From: "IllustratedMan-code" <IllustratedMan-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia: withPackages causes type comparison to fail
Date: Sat, 11 Apr 2026 15:20:09 +0000
Message-ID: <508649.c4229659823@nixpkgs.nixlore.dev>
In-Reply-To: <508649@nixpkgs.nixlore.dev>
References: <508649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508649#issuecomment-4229659823
X-GitHub-Login: IllustratedMan-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `precompile = false` did not seem to have any effect, though now I can't seem to reproduce this example:
```
> nix run nixpkgs#julia
julia> using REPL
julia> Base.Multimedia.displays[2] isa REPL.REPLDisplay
true
```
It only evaluates to false now. I've only just started to get into julia, but I did find this behavior to be a bit strange:

It appears the objectids of the parent modules (`REPL`) match, but the parent modules themselves don't match.
```
julia> objectid(parentmodule(REPL.REPLDisplay)) == objectid(parentmodule(typeof(Base.Multimedia.displays[2])))
true

julia> parentmodule(REPL.REPLDisplay) == parentmodule(typeof(Base.Multimedia.displays[2]))
false

julia> REPL == REPL
true
```

Not sure if this is normal behavior or if it's related.
