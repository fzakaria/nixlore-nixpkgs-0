From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Mon, 07 Sep 2026 23:17:29 +0000
Message-ID: <557896.c5576585593@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5576585593
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LLDB now works fine, thanks.
> 
> Another issue to consider:
> 
> ```
> $ nix shell -f . swiftPackages.swift
> > printf 'print(42)\n' | swiftc - -o /tmp/swift-test
> ```
> 
> fails as:
> 
> ```
>   ld.bfd: cannot find -lswiftSwiftOnoneSupport
>   ld.bfd: cannot find -lswiftCore
>   ld.bfd: cannot find -lswift_Concurrency
>   ld.bfd: cannot find -lswift_StringProcessing
> ```

`nix shell` doesn’t populate any environment variables. While `swiftc` is unwrapped, `clang` and `ld` are wrapped and expect dependencies to be found via the usual environment variables. This annoying but working as expected.

> `plutil` is also broken. Gives:
> 
> ```
> plutil: error while loading shared libraries:
> libFoundationEssentials.so: cannot open shared object file
> ```

The RPATH is probably getting dropped for some reason. The CMake does some odd things. Is that the only missing one?
