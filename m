From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Sun, 04 Oct 2026 16:10:49 +0000
Message-ID: <556193.rc4178383729@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4064240766@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4064240766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4178383729
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +  attrNameOf = version: "metal-toolchain_" + lib.replaceStrings [ "." ] [ "_" ] version;
> +
> +  # The Metal toolchain is versioned independently of Xcode: one toolchain
> +  # version has one content hash and can be exported from different Xcode
> +  # releases. The package version is therefore the toolchain's own, while
> +  # `xcodeRelease` is only used for the retrieval instructions and can be
> +  # overridden with any Xcode release known to export the same toolchain.
> +  requireMetalToolchain =

I'm not sure, I have been trying to keep it consistent with `darwin.xcode`/`darwin.requireXcode`, and `requireMetalToolchain` reads well, no? To "require" the toolchain from the user. Not a strong opinion and open to the idea that the consistency could be inappropriate

```nix
  metal-toolchain = pkgs.darwin.requireMetalToolchain {
    version = "32023.883";
    sha256 = "sha256-7/nR1TOnc3PtQxdjrL+3Trd29sHBhtwCyGkm1ao2IA4=";
  };
```
