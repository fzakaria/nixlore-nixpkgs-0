From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 21 Sep 2026 16:32:23 +0000
Message-ID: <556193.rc4064240766@nixpkgs.nixlore.dev>
In-Reply-To: <556193@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4064240766
X-GitHub-Login: DimitarNestorov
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

perhaps `wrapMetalToolchain` is more appropriate?
