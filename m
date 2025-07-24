From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 24 Jul 2025 17:35:30 +0000
Message-ID: <426401.c3114292348@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3114292348
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am currently building the same to see if I can repro your segfault.

In my build of it, no segfault occurred during the build, but I get a test failure in `vm-test-run-basic-multi-node-ceph-cluster`:

```
ceph: waiting for success: ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'
ceph: (finished: waiting for success: ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in', in 0.36 seconds)
ceph: waiting for success: ceph -s | grep 'HEALTH_OK'

!!!     monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")

!!! RequestedAssertionFailed: action timed out after 900 tries with one-second pause in-between
```

Scrolling further up, I do get the error from https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3111515366

That is despite reverting to snappy-1.2.1; I revided it in a separate file (so that nixpkgs can keep its newer version for non-Ceph), see code here:

https://github.com/nh2/nixpkgs/compare/924ab7b0eeb4f1970101f6b7d9949bb9aeda232e...840045328b1d5e3371cbcfb69115fb48ef8522cd

Maybe the reverted `snappy` needs to be passed not only to `ceph` but also other dependencies (e.g. `arrow-cpp`), otherwise it links the 1.2.2 one?

**Edit:** Indeed:

```sh
# ldd /nix/store/qharv7ya57nck8kpf1hmkhgg9xnj5hb1-ceph-19.2.2/bin/ceph-osd | grep snappy
	libsnappy.so.1 => /nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2/lib/libsnappy.so.1 (0x00007f04a1489000)
```

**Edit:** This shows all paths how `ceph` depends on `snappy`:

```sh
nix-store -q --tree $(NIX_PATH=nixpkgs=. nix-instantiate -A ceph) | grep -E '^├───|( ├───.*snappy)' | grep -B1 snappy
```

```
├───/nix/store/9b6wdh8nw14k75xb2c2qpwps43by3a0r-ceph-19.2.2.drv
│   ├───/nix/store/fb5swhqpj8aw2ck7ag6gzc0h5xy64hbs-snappy-1.2.2.drv
│   │   ├───/nix/store/fb5swhqpj8aw2ck7ag6gzc0h5xy64hbs-snappy-1.2.2.drv [...]
│   │   ├───/nix/store/fb5swhqpj8aw2ck7ag6gzc0h5xy64hbs-snappy-1.2.2.drv [...]
--
├───/nix/store/p9rfdk2d10k9wsxkwjdlx5rv45wyp9jb-rocksdb-7.9.2.drv
│   ├───/nix/store/fpg9r4ckvib5i57pp9gq5qiwi07r23bf-snappy-1.2.1.drv
│   ├───/nix/store/1axcrs6wgbsgsnb7lv176y8127x3cp03-snappy-1.2.2-dev.drv
│   │   ├───/nix/store/fpg9r4ckvib5i57pp9gq5qiwi07r23bf-snappy-1.2.1.drv [...]
│   │   ├───/nix/store/jpgs0qiwbj0p1kp2x7y355rbb88h77pf-snappy-1.2.2-dev
│   │   │   ├───/nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2
│       ├───/nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2 [...]
│       ├───/nix/store/jpgs0qiwbj0p1kp2x7y355rbb88h77pf-snappy-1.2.2-dev [...]
├───/nix/store/zf4fxbf9k013bsblnbaz7rw3nb20r0sa-arrow-cpp-19.0.1.drv
│   │   ├───/nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2 [...]
│   ├───/nix/store/fpg9r4ckvib5i57pp9gq5qiwi07r23bf-snappy-1.2.1.drv [...]
    │   ├───/nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2 [...]
    ├───/nix/store/fpg9r4ckvib5i57pp9gq5qiwi07r23bf-snappy-1.2.1.drv [...]
```

Same thing with fancy `nix why-depends` (for which I'd love to know how to use it on just `.drv`, without the `#` flakes way of working:

```
nix --extra-experimental-features nix-command --extra-experimental-features flakes why-depends --derivation --all 'nixpkgs#ceph' 'nixpkgs#snappy' 
```

```
/nix/store/wyw4lddqs3j12q82771w0xqw8cnjhn22-ceph-19.2.2.drv
├───/nix/store/fb5swhqpj8aw2ck7ag6gzc0h5xy64hbs-snappy-1.2.2.drv
├───/nix/store/hr7hm95ngm2bhjmbzkfgjps3g88a2i43-arrow-cpp-19.0.1.drv
│   └───/nix/store/fb5swhqpj8aw2ck7ag6gzc0h5xy64hbs-snappy-1.2.2.drv
└───/nix/store/wjksvika9ladfrw7dvg85qsx3lz3rg0d-rocksdb-7.9.2.drv
    └───/nix/store/fb5swhqpj8aw2ck7ag6gzc0h5xy64hbs-snappy-1.2.2.drv
```

So it's directly, via `arrow-cpp`, and via `rocksdb`.

**Edit:** Already `ceph`'s CMake picks up the wrong snappy:

```
-- Found snappy: /nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2/lib/libsnappy.so
```

So maybe I can specify it explicitly, trying that now:

https://github.com/nh2/nixpkgs/compare/924ab7b0eeb4f1970101f6b7d9949bb9aeda232e...6629e198980d825d60263b9b77b80e9efdce491e
