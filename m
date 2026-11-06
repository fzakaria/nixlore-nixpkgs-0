From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: pkgsi686Linux.openjdk is impossible to build without cache
Date: Fri, 06 Nov 2026 05:43:56 +0000
Message-ID: <583680.c6677931383@nixpkgs.nixlore.dev>
In-Reply-To: <583680@nixpkgs.nixlore.dev>
References: <583680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583680#issuecomment-6677931383
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as i can tell, this has nothing to do with a cache. this is a completely eval time error; there are no .drv paths to even pull from a cache, at this point. temurin-bin just doesn't have support for i686-linux (though support could be added if necessary, i assume, somewhere in [`temurin-bin/generate-sources.py`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/temurin-bin/generate-sources.py)). where are you seeing 32-bit openjdk being pulled in, out of curiosity? a *lot* more people would likely be hitting this if this was due to `services.pipewire.alsa.support32Bit`, presumably; that snippet gets copied around by folks [a LOT](https://github.com/search?q=language%3ANix+services+pipewire+alsa+support32Bit&type=code).
