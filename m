From: "ksf" <ksf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] comfyui: init at 0.15.1
Date: Wed, 15 Oct 2025 09:48:48 +0000
Message-ID: <441841.c3405538188@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841#issuecomment-3405538188
X-GitHub-Login: ksf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is kinda OT but I wouldn't bet on generic rocm builds: Before I bought a new GPU I was stuck with an RX 5500, no official support, but with an environment variable you could get it to work by pretending its' another GPU. That only worked up to a specific rocm version as then AMD updated the kernels, and now they were using instructions that my card didn't have. Not wanting to be stuck on the old version I did shop around for a generic build, found one, and lo and behold it worked... and was like 10x slower. Those hand-rolled kernels really do a lot of the heavy lifting.

Haven't tried the new rocm builds on unstable yet (which would be required, 6.3 doesn't support gfx1200), I just downloaded torch+rocm via pip. Definitely going to try once it hits stable.

...oh and I actually upgraded my dev flake to a FHS env because there's pip dependencies which come with executables. It'd sure be nice to have everything managed by nix and I did try for a good while but as I like to try out new techniques (which means custom nodes) and noone upstream cares about, well, frankly speaking, software design principles, it's just not worth the bother. If it was a thing that needed fixing once, sure, but it's an uphill battle against a fleeing target.

As far as security is concerned: Just run it as a different user. It is a web app, after all.
