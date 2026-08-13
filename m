From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mg: switch to troglobit's mg version
Date: Thu, 13 Aug 2026 09:31:03 +0000
Message-ID: <546583.c5278540942@nixpkgs.nixlore.dev>
In-Reply-To: <546583@nixpkgs.nixlore.dev>
References: <546583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546583#issuecomment-5278540942
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether it is a good idea to switch users to a fork silently. It _could_ make sense to init this as `mg-troglobit` and add some sort of
> 
> ```
> mg = lib.warnAlias "`mg` has been replaced by the more maintained fork by troglobit, `mg-troglobit`" mg-troglobit;
> ```
> 
> in `aliases.nix`. More maintained forks can make sense, but migrating users to forks silently always feels slightly wrong to me... But i am also not familiar with the whole ecosystem here, just noting a thought i had randomly while clicking into this PR

It looks like there are three versions of this.

* https://github.com/ibara/mg (the current version which has not been maintained for over 2 years)
* https://github.com/hboetes/mg (the version used by debian which is still actively maintained and just backports the OpenBSD-current ones)
* https://github.com/troglobit/mg (a version that also includes new features independently developed from OpenBSD)

How about we call this port `mg-troglobit` and introduce it as a new package and update `mg` to `hboetes` version?

cc @LordGrimmauld
