From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Mon, 07 Sep 2026 23:08:05 +0000
Message-ID: <557896.c5576508352@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5576508352
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLDB now works fine, thanks.

Another issue to consider:

```
$ nix shell -f . swiftPackages.swift
> printf 'print(42)\n' | swiftc - -o /tmp/swift-test
```

fails as:

```
  ld.bfd: cannot find -lswiftSwiftOnoneSupport
  ld.bfd: cannot find -lswiftCore
  ld.bfd: cannot find -lswift_Concurrency
  ld.bfd: cannot find -lswift_StringProcessing
```

---

`plutil` is also broken. Gives:

```
plutil: error while loading shared libraries:
libFoundationEssentials.so: cannot open shared object file
```

These are all on Linux. I haven't built Darwin from the latest.
