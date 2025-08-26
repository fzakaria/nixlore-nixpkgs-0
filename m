From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add better ways of handling/changing `nix` implementations
Date: Tue, 26 Aug 2025 00:15:40 +0000
Message-ID: <436936.c3222119108@nixpkgs.nixlore.dev>
In-Reply-To: <436936@nixpkgs.nixlore.dev>
References: <436936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436936#issuecomment-3222119108
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do note that Lix evolved its approach and the option you mention is not accurate anymore, we have now a `lixPackageSets` scope which acts like the `linuxPackages` scope.

In a short future, I intend to add a `lix` top-level module akin to `nix` and add `enable` option (while leaving obviously the defaults of today).

The `lix` top-level module will behave like `boot.kernelPackages` and receive the scope and automatically wire up the right overlays from-inside nixpkgs.

This doesn't address your immediate question of performing fine-grained feature detections of Lix versions. I'm not sure what can be done about that. `nixForLinking` was attempted and CppNix brought forth things like `nixComponents`.

Perhaps an adapter can be made for Lix which can feed `nixComponents` from a monolithic Lix scope as long as the argument can be discovered statically (via callPackage or so).

But I don't think these abstractions are set in the stone and things seems to be consistently evolving as we understand how to do things better.
