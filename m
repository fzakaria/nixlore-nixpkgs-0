From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeconf: enable checks
Date: Tue, 01 Dec 2026 03:11:10 +0000
Message-ID: <592512.r6124498095@nixpkgs.nixlore.dev>
In-Reply-To: <592512@nixpkgs.nixlore.dev>
References: <592512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592512#pullrequestreview-6124498095
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly looks good, seems like a good idea (especially since we already build the tests anyway). tested on {x86_64,aarch64,i686}-linux, as well as cross (which doesn't run tests). however, `pkgsStatic.libeconf` (and presumably all musl, though we didn't build through sqlite and python and all to check) fails with
```
error for: -j
expected to contain: invalid option -- 'j'
got: /build/source/build/econftool: unrecognized option: j Try 'econftool --help' for more information.
```
in `libeconf:tst_econftool1`.

we think that's because `econftool` uses `getopt.h`, which we think has different error messages depending on the libc. it's hardcoded at https://github.com/openSUSE/libeconf/blob/4a3e4b750b094115347915f1cccd8c6cbb4ad800/tests/tst-econftool1.sh#L11-L17. maybe that's one to disable, or make less fragile in some other way.
