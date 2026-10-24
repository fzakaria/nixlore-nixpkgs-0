From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Sat, 24 Oct 2026 19:15:13 +0000
Message-ID: <572133.rc4368195920@nixpkgs.nixlore.dev>
In-Reply-To: <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev> <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#discussion_r4368195920
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microkit-sdk/package.nix b/pkgs/by-name/mi/microkit-sdk/package.nix
> @@ -0,0 +1,251 @@
> [...]
> +  # Empty lists select all upstream boards/configurations.
> +  microkitBoards ? [ ],
> +  microkitConfigs ? [ ],
> +}:
> +
> +let
> +  llvmTools = with llvmPackages; [
> +    clang-unwrapped

oh, that's why hardening didn't happen, you use clang unwrapped.

but that's also why you needed to ads nostdinc everywhere for Microkit (although not seL4), we depend on some toolchain includes like stdint.

This is what we do in a downstream (of Microkit) project, I don't know if there's something that makes more sense for nixpkgs.

https://github.com/au-ts/sddf/blob/a7b042d2368546d4aa1e873fba30e06c6edc798e/flake.nix#L53
