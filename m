From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_7/10.aotriton: add filtered log build log output
Date: Wed, 09 Dec 2026 08:41:09 +0000
Message-ID: <598716.c7545383255@nixpkgs.nixlore.dev>
In-Reply-To: <598716@nixpkgs.nixlore.dev>
References: <598716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598716#issuecomment-7545383255
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> -  # This builds+installs
> -  installPhase = ''
> -    runHook preInstall
> -    # hydra's 64 MiB log limit workaround
> -    ninja -j$NIX_BUILD_CORES install \
> -      | awk '/^\[[0-9]+\/[0-9]+\] / && ++n % 1000 { next } { print; fflush() }'
> -    runHook postInstall
> -  '';
> ```
> 
> ?

yes, no custom installphase at all :)
