From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Fri, 25 Jul 2025 19:48:57 +0000
Message-ID: <426401.c3120140709@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3120140709
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [threw ceph and its tests from my branch into my Hydra](https://hydra.cloud.bsocat.net/eval/430321) (so they sit in my cache now too)

Cool!

I had success with overriding `snappy` for `ceph` + its `arrow-cpp` and `rocksdb` inputs.

But I so far did not manage to replace `ceph`'s CMake output

```
-- Found snappy: /nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2/lib/libsnappy.so
```

to be `1.2.1` by putting the `1.2.1` version earlier in `PKG_CONFIG_PATH`.

I see the `pkg-config` invocations made by CMake in `strace` and they output the `1.2.1` versions if I run them directly, but somehow CMake still picks the `1.2.2` version if it's anywhere in the closure. I don't understand how that cam be.
