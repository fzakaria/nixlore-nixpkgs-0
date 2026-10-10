From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gravit: drop
Date: Sat, 10 Oct 2026 14:34:24 +0000
Message-ID: <571717.rc4237955651@nixpkgs.nixlore.dev>
In-Reply-To: <571717.patch.6dda82bae07e@nixpkgs.nixlore.dev>
References: <571717@nixpkgs.nixlore.dev> <571717.patch.6dda82bae07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571717#discussion_r4237955651
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gravit/package.nix b/pkgs/by-name/gr/gravit/package.nix
> @@ -11,7 +11,7 @@
>    libGLU,
>    libGL,
>    libpng,

issue (blocking): Switching the interpreter breaks the bundled spawn scripts, even though the package builds.

- [`functions.lua:22-27`](https://github.com/gak/gravit/blob/fdf5ee0dd09942f31bdaee4d892bce50d4870750/spawn/functions.lua#L22-L27) passes a fractional seed to `math.randomseed`. Running the actual helper with Lua 5.5.1 fails with `number has no integer representation`; the same call succeeds with the current Lua 5.2.4 input. The supplied spawn scripts use this helper.
- [`merging-galaxies.gravitspawn:105`](https://github.com/gak/gravit/blob/fdf5ee0dd09942f31bdaee4d892bce50d4870750/spawn/merging-galaxies.gravitspawn#L105) assigns to the loop variable `i`. `luac -p` rejects this script on 5.5. It also calls the removed `math.pow` at line 228.

[`cmdSpawn`](https://github.com/gak/gravit/blob/fdf5ee0dd09942f31bdaee4d892bce50d4870750/src/command.c#L458-L469) cancels the simulation when these Lua calls fail. Could we address the bundled-script incompatibilities before switching the interpreter? I reproduced the helper and parser failures on x86_64-linux, but have not validated a complete fix. The build report does not exercise this path.
