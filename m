From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Sun, 22 Nov 2026 21:34:27 +0000
Message-ID: <496059.rc4660127038@nixpkgs.nixlore.dev>
In-Reply-To: <496059.rc4655791265@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.rc4655791265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4660127038
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix b/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cargoHash = "sha256-7s1K80YIuqeEw0jhkXOCOdBKEMN/2v/FWPk3X7SaBDE=";
> +
> +  # Necessary because our `cc-wrapper` doesn't understand MSVC link options.
> +  # -flavor link which will break the whole command-line processing for the ld.lld linker.
> +  RUSTFLAGS = "-C linker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}ld.lld -C linker-flavor=lld-link";
> +  # Does not support MSVC style options yet (?).
> +  auditable = false;
> +  hardeningDisable = [

Thanks, I wasn't familiar with that.
