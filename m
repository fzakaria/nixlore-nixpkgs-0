From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-26.05] openssl_3_6: backport security patches for 2026-12-01
Date: Sat, 05 Dec 2026 03:26:09 +0000
Message-ID: <596169.c7431056516@nixpkgs.nixlore.dev>
In-Reply-To: <596169@nixpkgs.nixlore.dev>
References: <596169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596169#issuecomment-7431056516
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > from what we can tell, none of the issues that affected 4.1 but not 3.5 apply to 3.6, but would appreciate extra eyes on this.
> 
> That's only accurate for one of the issues (https://openssl-library.org/news/vulnerabilities/#CVE-2026-120665 affects a feature only introduced in 4.0: [openssl/openssl@6c3edd4](https://github.com/openssl/openssl/commit/6c3edd4f3a8ad16b0b17a3d2507752c78036a524)). The other one is in 3.6:
> 
> https://openssl-library.org/news/vulnerabilities/#CVE-2026-120667 was introduced by the function signature change from `int` to `long`, which is in 3.6: [openssl/openssl@bb86c43](https://github.com/openssl/openssl/commit/bb86c43fa88ce485b13f94514dddb08ce8f60280)
> 
> It is related to the commit you encountered backport issues with. Maybe you can pick the 4.0 patch directly?

thanks for noticing that one, i missed that. i tried to backport it directly from the 4.0 branch, but im seeing a ton of conflicts and it doesn't apply very well. even if the code itself applies, the build fails. i feel a bit uneasy about taking a security patch to openssl that doesn't apply well, especially in such critical parts of an important library. do you have a version of that patch that works on the 3.6 branch?
