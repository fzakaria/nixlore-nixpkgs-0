From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.tuxedo-drivers: 4.14.0 -> 4.15.4
Date: Tue, 09 Sep 2025 05:14:16 +0000
Message-ID: <441147.c3268901286@nixpkgs.nixlore.dev>
In-Reply-To: <441147@nixpkgs.nixlore.dev>
References: <441147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441147#issuecomment-3268901286
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you are probably using a cached version of the build for the newer kernels somehow. This does not build for me locally on any kernel version. It fails due to the `cp etc usr /` line in the make script that was introduced recently, we might have to patch out that line

how did you try to build it locally? (I used `nix-build -A linuxKernel.packages.linux_6_16.tuxedo-drivers` in the local checkout of this pr)
maybe you are referencing it from a global (unchanged) nixpkgs, like from `NIX_PATH` or the flake registry?
