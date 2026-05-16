From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: 0.61.0 -> 0.61.1
Date: Sat, 16 May 2026 13:31:51 +0000
Message-ID: <515178.r4303694652@nixpkgs.nixlore.dev>
In-Reply-To: <515178@nixpkgs.nixlore.dev>
References: <515178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515178#pullrequestreview-4303694652
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@NixOS/nixpkgs-merge-bot merge

Works fine on `aarch64-darwin`:

```console
$ nix build github:r-ryantm/nixpkgs/b82095c3bd81eb98673d0223101c9d4e77ef586e#swiftformat
$ readlink -f result
/nix/store/67cqcc4nhhsig37ddsqr1sm5icbmkr9q-swiftformat-0.61.1
$ ./result/bin/swiftformat --version
0.61.1
$ echo "class test{}" > test.swift
$ ./result/bin/swiftformat --swiftversion 5.8 test.swift
Running SwiftFormat...
SwiftFormat completed in 0.01s.
1/1 files formatted.
$ cat test.swift
class test {}
$ ./result/bin/swiftformat --swiftversion 5.8 test.swift
Running SwiftFormat...
SwiftFormat completed in 0s.
0/1 files formatted.
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
