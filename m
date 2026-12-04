From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-26.05] openssl_3_6: backport security patches for 2026-12-01
Date: Fri, 04 Dec 2026 18:37:45 +0000
Message-ID: <596169.c7420693197@nixpkgs.nixlore.dev>
In-Reply-To: <596169@nixpkgs.nixlore.dev>
References: <596169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596169#issuecomment-7420693197
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from what we can tell, none of the issues that affected 4.1 but not 3.5 apply to 3.6, but would appreciate extra eyes on this.

That's only accurate for one of the issues (https://openssl-library.org/news/vulnerabilities/#CVE-2026-120665 affects a feature only introduced in 4.0: https://github.com/openssl/openssl/commit/6c3edd4f3a8ad16b0b17a3d2507752c78036a524). The other one is in 3.6:

https://openssl-library.org/news/vulnerabilities/#CVE-2026-120667 was introduced by the function signature change from `int` to `long`, which is in 3.6: https://github.com/openssl/openssl/commit/bb86c43fa88ce485b13f94514dddb08ce8f60280

It is related to the commit you encountered backport issues with. Maybe you can pick the 4.0 patch directly?
