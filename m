From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: pullImage of nixos/nix 2.28.5 or later fails with "not allowed to refer to other store paths"
Date: Sat, 27 Sep 2025 10:20:00 +0000
Message-ID: <445481.c3341477743@nixpkgs.nixlore.dev>
In-Reply-To: <445481@nixpkgs.nixlore.dev>
References: <445481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445481#issuecomment-3341477743
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know whether the result of pullImage normally wants references to stick around for some reason that's keeping it from applying the same across the board?

I'm not an expert on the `dockerTools` by any means, but my understanding is that the tarball should always be self contained. I don't foresee any problems if `unsafeDiscardReferences` were to be enabled by default. It's a rather niche problem though. People don't run into this very often when the build closure of the FOD contains the same paths as in the docker image.
