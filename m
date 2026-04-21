From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Tue, 21 Apr 2026 13:27:54 +0000
Message-ID: <511070.c4288897240@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4288897240
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nodejs-slim issue is related to openssl which should be fixed in a completely different pr IMO.

I agree the `nodejs-slim` issues should be addressed in another PR. I was noting that problem because it the only thing in my testing that failed to build. The OpenSSL problem (fixed in https://github.com/NixOS/nixpkgs/pull/510554) is not the only one though. I ended up also having to disable the following tests. I’m not opening a PR for that because I don’t know whether it’s the right fix. My goal was only getting to the point I can build .NET and mpv.

```nix
"test-esm-import-meta-main-eval"
"test-worker-debug"
"test-worker-track-unmanaged-fds"
```

After that, everything except for `python313Packages.aiohttp` built, which is failing due to the [CVE-2026-3644](https://nvd.nist.gov/vuln/detail/cve-2026-3644) fix in https://github.com/NixOS/nixpkgs/pull/508075. There is an open PR upstream to fix it at https://github.com/aio-libs/aiohttp/pull/12395, but I’ll leave it for the maintainers to cherry-pick or for upstream to commit a fix. I’m not touching something sensitive outside my usual area that just to fix a build.
