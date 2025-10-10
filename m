From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 14:11:26 +0000
Message-ID: <445447.c3390369369@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3390369369
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix cannot dictate to random projects about their dependencies "hey you need to updated cmake to 4 in your project **because Nix said so**".

Hey, this is bound to happen anyway as the entire world moves to cmake4. It's happening here sooner because we are all trying to keep the development loop short to get features first and are willing to deal with breakage. The true root cause is cmake dropping backwards compatibility and thus forcing everyone to eventually update, which is kind of fair given that in many cases is just bumping the minimum required version.[^0].

As already mentioned, you should expect some hiccups with unstable and TBH nix makes it doable to deal with it. My NixOS and home-manager configs track lockfiles and I only try out new updates on a branch, so if things go wrong I can just switch back to my master branch. Maybe this process could use some extra tooling?

I think we all got too comfy with unstable being somewhat really stable. This is more a reminder that things can go wrong, so we have to be prepared, and that sadly nix doesn't have the infra it'd take to run more extensive testing.


[^0]: Although if it only takes that, why not try to support older files?
