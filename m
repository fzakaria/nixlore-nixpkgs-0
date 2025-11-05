From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: unbreak on darwin
Date: Wed, 05 Nov 2025 21:50:38 +0000
Message-ID: <458797.c3493661828@nixpkgs.nixlore.dev>
In-Reply-To: <458797@nixpkgs.nixlore.dev>
References: <458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458797#issuecomment-3493661828
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we know why we need to workaround this way? https://github.com/NixOS/nixpkgs/pull/445934 had no issue so maybe an update of some dep hit an edge case and we exposed an upstream bug. 
I'm running a bisect to try to find the nixpkgs commit that broke this.

> I don’t have an x86_64-darwin device.

With Rosetta you can do `nix-build -A ispc --argstr system "x86_64-darwin"` to have build/host be treated as `x86_64-darwin`, which will also run tests
