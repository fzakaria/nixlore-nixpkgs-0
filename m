From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 05 Oct 2026 05:49:02 +0000
Message-ID: <556193.rc4181056069@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4160610154@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4160610154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4181056069
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    version = "32023.883";
> +    sha256 = "sha256-7/nR1TOnc3PtQxdjrL+3Trd29sHBhtwCyGkm1ao2IA4=";
> +  };
> +
> +  metal-toolchain =
> +    self."${attrNameOf (
> +      if (stdenvNoCC.targetPlatform ? metalToolchainVer) then
> +        stdenvNoCC.targetPlatform.metalToolchainVer

`xcodeVer` is meant to be used for cross-compilation. As you can see no one has updated the value for years. I'd argue that we should remove `xcodeVer` too but that's out of scope for this PR. If we want to create `metalToolchainVer` we should also define it in the various sets in `lib.systems`. But the current toolchain version is most likely incompatible with Xcode 12.3. And then if someone eventually does update the Xcode version they should also update the Metal toolchain version which is a maintenance burden I prefer we avoid.

When using Metal you should always be using the latest available toolchain no matter the target platform. In the future if someone really needs an older version for cross-compilation they can open an issue and it can be easily added. For now you're adding Metal to be used by another Darwin package so we definitely don't need `metalToolchainVer`.
