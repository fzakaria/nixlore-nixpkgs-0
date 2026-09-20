From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Sun, 20 Sep 2026 10:48:38 +0000
Message-ID: <556193.rc4056764023@nixpkgs.nixlore.dev>
In-Reply-To: <556193@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4056764023
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      oldAttrs:
> +      oldAttrs
> +      // {
> +        pname = "metal-toolchain";
> +        inherit version;
> +        inherit meta;
> +      }
> +    );

There are a lot of useful binaries in the `usr/bin` directory of the toolchain. Nix users expect to have those available in a `bin` subdirectory of the package. Do you mind wrapping the toolchain in a `stdenvNoCC.mkDerivation` which contains a `bin` folder symlinked to the `usr/bin` of the toolchain. Also let's symlink the whole toolchain to `Library/Developer/Toolchains/Metal.xctoolchain`.

https://github.com/user-attachments/assets/4ae2eb20-3396-4b7d-bdbe-9aa943d80307
