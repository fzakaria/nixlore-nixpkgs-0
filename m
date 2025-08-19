From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] chromium,electron: fix build with rust 1.89.0
Date: Tue, 19 Aug 2025 16:18:31 +0000
Message-ID: <434962.rc2285746607@nixpkgs.nixlore.dev>
In-Reply-To: <434962.patch.283050e8c7ee@nixpkgs.nixlore.dev>
References: <434962@nixpkgs.nixlore.dev> <434962.patch.283050e8c7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434962#discussion_r2285746607
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -151,6 +131,15 @@ in
> [...]
> +    # Fix build with Rust 1.89.0
> +    ++ lib.optionals (lib.versionOlder info.version "38") [
> +      # https://chromium-review.googlesource.com/c/chromium/src/+/6624733
> +      (fetchpatch {
> +        name = "Define-rust-no-alloc-shim-is-unstable-v2.patch";
> +        url = "https://github.com/chromium/chromium/commit/6aae0e2353c857d98980ff677bf304288d7c58de.patch";
> +        hash = "sha256-Dd38c/0hiH+PbGPJhhEFuW6kUR45A36XZqOVExoxlhM=";
> +      })

If you are carrying this patch over in electron instead of chromium (which is appreciated, thanks), consider also moving `chromium-134-rust-1.86-mismatched_lifetime_syntaxes.patch` (or `chromium-137-rust-FTBFS-suppress-warnings.patch`) there.

I have no strong preference on this and also won't block on this, but just consider it.

Either way, it would be cool if you could elaborate what made you add this patch to electron but not the other.
