From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero-{cli,gui}: 0.18.4.3 -> 0.18.4.4
Date: Mon, 01 Dec 2025 17:46:51 +0000
Message-ID: <464844.c3597995637@nixpkgs.nixlore.dev>
In-Reply-To: <464844@nixpkgs.nixlore.dev>
References: <464844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464844#issuecomment-3597995637
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The trezor source tree is now vendored, so the external repo is no longer required.
>
> No?
>
> ```
> monero-cli> CMake Warning at cmake/CheckTrezor.cmake:130 (message):
> monero-cli>   Trezor protobuf messages could not be regenerated (err=1, python ).OUT: ,
> monero-cli>   ERR: Traceback (most recent call last):
> monero-cli> 
> monero-cli>     File "/build/source/src/device_trezor/trezor/tools/build_protob.py", line 20, in <module>
> monero-cli>       raise ValueError(
> monero-cli>       ...<2 lines>...
> monero-cli>       )
> monero-cli> 
> monero-cli>   ValueError: trezor-common submodule seems to be missing.
> monero-cli> 
> monero-cli>   Use "git submodule update --init --recursive" to retrieve it.
> monero-cli> 
> monero-cli>   .Please read src/device_trezor/trezor/tools/README.md
> monero-cli> Call Stack (most recent call first):
> monero-cli>   CMakeLists.txt:704 (include)
> monero-cli> 
> monero-cli> 
> ```
I was going off of this commit [ad72b13](https://github.com/monero-project/monero/commit/ad72b1307fdd53f14341fd5620fa7beb22c56018). Regardless, I've reverted those changes and removed the `-fpermissive` flag.

My assumption is that the cmake error is an upstream problem, but I'd need to compile to verify.
