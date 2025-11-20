From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fix build
Date: Thu, 20 Nov 2025 20:47:19 +0000
Message-ID: <463209.rc2547627014@nixpkgs.nixlore.dev>
In-Reply-To: <463209.rc2545643445@nixpkgs.nixlore.dev>
References: <463209@nixpkgs.nixlore.dev> <463209.rc2545643445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463209#discussion_r2547627014
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -16,33 +16,30 @@
> [...]
> -  rev = "a1be5a7bece7af43ebd76910eb0020c1cf3c0798";
> -in
> -
> -rustPlatform.buildRustPackage {
> -  pname = "veloren";
> -  inherit version;
> +  # https://gitlab.com/api/v4/projects/10174980/repository/tags/nightly
> +  version = "0-unstable-2025-11-16";

The main problem is that veloren uses unstable rust, so you can't really build a specific version unless the rust toolchain in Nixpkgs (mostly) matches what they use upstream.

What I had done so far was to use the latest release, use stable rust with RUSTC_BOOTSTRAP and backport fixes when the Nixpkgs toolchain is updated and becomes newer than the release, which happens about every 6 months.

I think that if you go with nightly we'll have to deal with far more frequent breackages, which I really don't want to do. Well, unless you become the maintainer...
