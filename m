From: "NiklasVousten" <NiklasVousten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crab-hole: 0.1.12 -> 0.2.0
Date: Fri, 08 May 2026 11:40:30 +0000
Message-ID: <509370.c4406119659@nixpkgs.nixlore.dev>
In-Reply-To: <509370@nixpkgs.nixlore.dev>
References: <509370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509370#issuecomment-4406119659
X-GitHub-Login: NiklasVousten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream package did some config changes, which will result in a breaking change regarding the config. While this will not affect the crab-hole nix package, it will affect the [`service.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/crab-hole.nix). Should this be handled or would such a breaking change be allowed?

I played around in adapting the service file, renaming affected settings, and raising warnings. So something similar to `mkRenamedOptionModule`, but this would not be applied if the config File option would be used.
The service file has a `checkConfig` feature, so this would prevent a rebuild with an incorrect config.

What is the standard approach in handling such cases?
You reviewed the initial PR of this package @misuzu, what are your suggestions?
