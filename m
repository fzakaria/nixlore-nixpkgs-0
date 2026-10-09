From: "sopyb" <sopyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpm{,-unwrapped}: init at 2026.7
Date: Fri, 09 Oct 2026 18:48:27 +0000
Message-ID: <558921.c6087175132@nixpkgs.nixlore.dev>
In-Reply-To: <558921@nixpkgs.nixlore.dev>
References: <558921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558921#issuecomment-6087175132
X-GitHub-Login: sopyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @arunoruto, sorry I've been really busy the past week and I probably will be the next week as I prepare to attend a local FOSS conference. I will probably be able to give it a proper look only on the Monday after that on October 19th.

(I've also fallen down a self-hosting rabbit hole since starting this PR so that's also draining my free time)

I really appreciate the work, for the fetchMpm I basically had the same approach except I ran into the issue of dependencies for toolboxes, so I was thinking of dropping the `--no-deps` since that'd take care of it, or to find the time to make a dependency graph for all the toolboxes.

For the MATLAB derivation I went with the approach of taking the list of toolboxes and installing them with `mpm install` on top of the base MATLAB. Since I don't think that should cause issues, but have yet to test I was really hoping of having the package manager merged before sinking too much time into it.

I personally got base Matlab R2026aU5 running without issue, if it would help you I can share the FHS with you, but it's mainly the extras of doronbehar's nix-matlab and matching the MathWorks' official base dependencies.

Something of note is that mpm fetches the latest version of mpm to the download directory so you may want to remove that to have consistent FODs. (in case you didn't find this already)
