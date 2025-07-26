From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sat, 26 Jul 2025 00:54:30 +0000
Message-ID: <426401.c3120851596@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3120851596
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nh2/nixpkgs/compare/924ab7b0eeb4f1970101f6b7d9949bb9aeda232e...583751142114329298b2933b0bb8bc428a3c939c

```
-- Found snappy: /nix/store/xa7kddf0v5rs225y51zydj0a7sg7naqa-snappy-1.2.1/lib/libsnappy.so
```

That looks good, but:

```
ldd /nix/store/zfvgdy93769jji2i8amzjbqi8lb0srdh-ceph-19.2.2/bin/ceph-osd | grep snappy
	libsnappy.so.1 => /nix/store/zpq19iaf3myr4p8m1vjb7yqq2lmk36a1-snappy-1.2.2/lib/libsnappy.so.1 (0x00007fa47d4b9000)
```

Still the wrong lib was linked!

Nixpkgs to blame, or CMake?
