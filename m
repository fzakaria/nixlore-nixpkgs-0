From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 02:17:33 +0000
Message-ID: <557896.c5594769653@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#issuecomment-5594769653
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (On linux)
> 
> ```
> >  nix-shell --pure -I nixpkgs=. \
>     -p swiftPackages.swift swiftPackages.swiftpm \
>     --run '
>       cd "$(mktemp -d)"
>       swift package init --type executable
>       swift build --build-system swiftbuild
>     '
> Creating executable package: tmp.iSREC0lUeW
> Creating Package.swift
> Creating .gitignore
> Creating Sources
> Creating Sources/tmp.iSREC0lUeW/tmp_iSREC0lUeW.swift
> /tmp/nix-shell-2756581-2465848208/rc: line 6: 2756712 Segmentation fault         (core dumped) swift build --build-system swiftbuild
> ```

From what I understand, Swift Build in Swift 6.2 is a work in progress. I don’t think it’s expected to work on Linux yet. It’s packaged in preparation for Swift 6.3 and Swift 6.4 (where it will be enabled by default). The `swbuild` tool may also be useful on Darwin as a replacement for xcbuild (though it comes with its own caveats).
