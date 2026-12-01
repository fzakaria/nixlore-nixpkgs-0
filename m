From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: unbreak packages on darwin (4/8)
Date: Tue, 01 Dec 2026 17:13:22 +0000
Message-ID: <596122.c7318952944@nixpkgs.nixlore.dev>
In-Reply-To: <596122@nixpkgs.nixlore.dev>
References: <596122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596122#issuecomment-7318952944
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reference if you want to include `slimevr-server` back on this PR, or for a later PR:
> 
> https://github.com/NixOS/nixpkgs/blob/6e307b6b2f4e8b9950bc83f90a22cdf4cbc8b951/pkgs/by-name/pl/plantuml/package.nix#L68-L72
> 
> Gradle on darwin usually needs this + `__darwinAllowLocalNetworking = true;`

Thanks, that makes sense!

It also looks like I need to fix the `libhidapi-hidraw.so / libhidapi.so` symlink in `slimevr-server` (which is Linux-only), so I'll handle `slimevr-server` in a separate PR after testing it properly.

For now I'm running `nixpkgs-review-gha` on these 7 pkgs, though GitHub Actions Darwin runners are so scarce it keeps timing out on "Waiting for a runner to pick up this job..." LOL
