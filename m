From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Improve Cargo.lock mismatch error message
Date: Mon, 15 Jun 2026 16:17:55 +0000
Message-ID: <531979.rc3414950504@nixpkgs.nixlore.dev>
In-Reply-To: <531979.patch.90e0b52d9274@nixpkgs.nixlore.dev>
References: <531979@nixpkgs.nixlore.dev> <531979.patch.90e0b52d9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531979#discussion_r3414950504
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -67,16 +67,17 @@ cargoSetupPostPatchHook() {
>        fi
>  
>        echo
> -      echo "ERROR: cargoHash or cargoSha256 is out of date"
> +      echo "ERROR: Cargo.lock is not the same as in $cargoDepsCopy"

I've changed the wording here "the same in" vs "the same as in". I think the former doesn't make sense and it was probably a typo.
