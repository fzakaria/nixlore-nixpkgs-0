From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 05 Oct 2026 05:07:14 +0000
Message-ID: <556193.rc4180883105@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4064240766@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4064240766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4180883105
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

> `requireMetalToolchain` reads well

Yeah, on second thought let's keep `requireMetalToolchain` as it makes more sense from a consumer standpoint! `wrapMetalToolchain` made more sense to me as a developer since that is what the function does now but I agree it's weird if you're only passing a version and a hash as arguments.

EDIT: I can't resolve this thread for some reason. Feel free to mark it as resolved if you can.
