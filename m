From: "tuky" <tuky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: Legacy 580 drivers not available
Date: Wed, 01 Apr 2026 16:08:36 +0000
Message-ID: <503740.c4171174002@nixpkgs.nixlore.dev>
In-Reply-To: <503740@nixpkgs.nixlore.dev>
References: <503740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503740#issuecomment-4171174002
X-GitHub-Login: tuky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in case you're wondering how to fix building your stable 25.11 nixos right now, you need:

`boot.extraModulePackages = [ config.boot.kernelPackages.nvidiaPackages.legacy_580 ];`

and

`hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_580;`
