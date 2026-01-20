From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Tue, 20 Jan 2026 05:56:22 +0000
Message-ID: <479404.r3680458394@nixpkgs.nixlore.dev>
In-Reply-To: <479404@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#pullrequestreview-3680458394
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I needed to add the following to get a successful compilation on aarch64-apple-darwin:

```
env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-DBIND_8_COMPAT";
```

With this in place the build succeeds and produces an executable. I don't know enough to validate any nontrivial functionality, but basic CLI invocations work:

```console
$ ./result/bin/openarc -V    
openarc: OpenARC Filter v1.3.0
        Compiled with OpenSSL 3.6.0 1 Oct 2025
        SMFI_VERSION 0x1000001
        libmilter version 1.0.1
        libopenarc 1.3.0:
```
