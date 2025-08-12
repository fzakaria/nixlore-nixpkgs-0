From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 11:35:49 +0000
Message-ID: <427944.c3178945584@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3178945584
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yeah! [Trying out gfx9-generic](https://github.com/NixOS/nixpkgs/pull/427944/files#diff-27b84dc09b481d8d741a78889e4bd965217b0f6bdef0da5420c8a196903666c4R199) to save how many separate kernels are needed and it'd be great to confirm it works correctly on 906
> 
> I am not finding any great documentation on how the ROCm subsystem works in NixOS - do you have a minimum sample configuration for this build target assuming I just swap my system's nixpkgs flake input to your branch?
> 
> Is the easiest way to just use an overlay and override `clr` with `[ "gfx9-generic" ]` as the `localGpuTargets`?
> 
> Using an extremely simple overlay as follows produces an error during build time:
> 
> ```
>   nixpkgs.overlays = [
>     (final: prev: {
>       rocmPackages = prev.rocmPackages.overrideScope (
>         rocmFinal: rocmPrev: {
>           clr = rocmPrev.clr.override {
>             localGpuTargets = [ "${targetGfx}" ];
>           };
>         }
>       );
>     })
>   ];
> ```
> 
> When `targetGfx` is `gfx906` I see:
> 
> And when `targetGfx` is `gfx9-generic` I see:

What you've done looks correct, but CK is unhappy about building for only that overridden target. I'll take a look.
