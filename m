From: "bearmannl" <bearmannl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: evdi
Date: Fri, 12 Dec 2025 08:10:10 +0000
Message-ID: <467780.c3645393135@nixpkgs.nixlore.dev>
In-Reply-To: <467780@nixpkgs.nixlore.dev>
References: <467780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467780#issuecomment-3645393135
X-GitHub-Login: bearmannl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Same problem here, even the latest kernel (6.18) module fails to build with similar error output
> > Changing to nixpkgs#linuxPackages_6_17 solves the issue. The latest release of evdi was written for linux kernel version 6.17
> 
> [@carbonnelleg](https://github.com/carbonnelleg) The git version of `evdi` seems to have added the support of 6.18 kernel that not yet released.
> 
> Workarounds for using latest git version is mentioned above, and I'll create a bump PR once the new version of `evdi` released

As also referenced here:
[Unable to build on kernel-6.18](https://github.com/DisplayLink/evdi/issues/545)

To be exact, this is the exact commit that fixes it:
[[Support Linux v6.18] Remove lock on device->struct_mutex](https://github.com/DisplayLink/evdi/commit/cc97fab0e2cfc7fba980f645b4901280018586db)

So people understand, this was caused because struct_mutex was removed in kernel 6.18. It isn't directly a DisplayLink/evdi issue.
