From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 12 Oct 2025 21:46:50 +0000
Message-ID: <448456.c3395390338@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3395390338
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Kitt3120](https://github.com/Kitt3120) What GPU? If AMD, I assume this is an AMD issue (I use Resolve with Nvidia, and have also done basic testing on an Intel iGPU). Perhaps there is some lib missing in the FHS env, or on the host in `hardware.graphics.extraPackages`?

Yes, I am using an RX 7900 XTX. So you're onto something with it being AMD-related.

My `hardware.graphics.extraPackages` contains:

- rocmPackages.hipblas
- rocmPackages.rocblas
- ocl-icd

I also have the systemd tmpfile fix applied that is mentioned in the wiki (https://wiki.nixos.org/wiki/AMD_GPU#HIP). I'll try to disable that for now and try again.

Edit: Looks like there are some problems with hipblas in general at the moment. For example, Steam doesn't even build atm. Latest master also borked my OpenRGB, can't build right now. Will try to find a working commit tomorrow

Edit 2: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3396407874 user harryaskham found d33e926c80e6521a55da380a4c4c44a7462af405 to be the last commit that hipblas builds. I used that commit as my flake input, and my system builds again (including steam), but DaVinci still does not work. Not the version from that commit, nor the latest version from master.
