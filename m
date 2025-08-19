From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] chromium,electron: fix build with rust 1.89.0
Date: Tue, 19 Aug 2025 17:47:49 +0000
Message-ID: <434962.rc2285931190@nixpkgs.nixlore.dev>
In-Reply-To: <434962.rc2285746607@nixpkgs.nixlore.dev>
References: <434962@nixpkgs.nixlore.dev> <434962.rc2285746607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434962#discussion_r2285931190
X-GitHub-Login: yuyuyureka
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

The changes in rust-1.89-mismatched_lifetime_syntaxes are required for old electron versions (in the chromium-134- variant), new electron versions (in the chromium-138- variant) and for the current chromium version (also in the chromium-138- variant).

I found it more readable having the two versions of rust-1.89-mismatched_lifetime_syntaxes in one place, rather than

- adding !isElectron in the chromium drv and duplicating the patch in electron
- or version-gating the chromium-138- patch so that it is only added to versions where it applies, and having the chromium-134- patch only in electron

If that is fine with you, we could move both versions of the patch to electron once chromium and ungoogled-chromium are updated to a version which includes the change.
