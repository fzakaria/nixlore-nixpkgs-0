From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.miopen: strip dependency on prebuilt kernels for hardware that's not requested
Date: Mon, 26 Jan 2026 16:37:45 +0000
Message-ID: <484006.r3706917230@nixpkgs.nixlore.dev>
In-Reply-To: <484006@nixpkgs.nixlore.dev>
References: <484006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484006#pullrequestreview-3706917230
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea looks reasonable, needs rebased, a conflict resolved, and treefmt ran so it passes the format linter.

Commit should be titled "rocmPackages.miopen: …"

Your example in the PR description is still going to pull in all ISA builds for anything that depends on ROCm through the global toggle. If you want to do that globally right now you need something like this. You also probably do not need to link /opt/rocm globally.

```nix
 config.rocmSupport = true;
 overlays = [
   (final: prev: {
    rocmPackages = prev.rocmPackages.overrideScope (
     fs: ps: {
       clr = ps.clr.override { localGpuTargets = [ "gfx1030" ];};
     }
    );
   })
 ];
```
