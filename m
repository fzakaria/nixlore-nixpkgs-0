From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Fri, 06 Mar 2026 15:24:11 +0000
Message-ID: <492341.c4012386058@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4012386058
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libraop` fails to build on `aarch64-linux`:

```
[...]
Running phase: buildPhase
[...]
g++ bin/linux/arm64/cross_log.o bin/linux/arm64/cross_ssl.o bin/linux/arm64/cross_util.o bin/linux/arm64/cross_net.o bin/linux/arm64/platform.o bin/linux/arm64/cliraop.o bin/linux/arm64/pairing.o bin/linux/arm64/bplist.o lib/linux/arm64/libraop.a libcodecs/targets/linux/arm64/libcodecs.a libmdns/targets/linux/arm64/libmdns.a -lstdc++ -latomic -lpthread -ldl -lm -L. -lcrypto -o bin/cliraop-linux-arm64
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: cannot find libcodecs/targets/linux/arm64/libcodecs.a: No such file or directory
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: cannot find libmdns/targets/linux/arm64/libmdns.a: No such file or directory
collect2: error: ld returned 1 exit status
make: *** [Makefile:85: bin/cliraop-linux-arm64] Error 1
```
