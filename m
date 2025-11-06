From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mitigate the change of pname/version special value
Date: Thu, 06 Nov 2025 13:58:39 +0000
Message-ID: <458150.rc2499067774@nixpkgs.nixlore.dev>
In-Reply-To: <458150.rc2496313708@nixpkgs.nixlore.dev>
References: <458150@nixpkgs.nixlore.dev> <458150.rc2496313708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458150#discussion_r2499067774
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -237,6 +237,11 @@ lib.extendMkDerivation {
>      in
>  
>      derivationArgs
> +    # Compatibility layer for empty-string pname/version exclusion for Nixpkgs 25.11.
> +    // lib.optionalAttrs (!(lib.oldestSupportedReleaseIsAtLeast 2511)) (
> +      lib.optionalAttrs (pname == "") { pname = null; }
> +      // lib.optionalAttrs (version == "") { version = null; }
> +    )

My understanding:

* `lib` will be in `master` until ~Jan 2026, and will be in `release-25.11` for its lifetime
* `lib2511` is what will be on `master` starting ~Jan 2026 through til ~July 2026, and will be in `release-26.05` for its lifetime.
* `lib2605` is what will be on `master` starting ~Jul 2026, and will be in `release-26.11` for its lifetime.

So yes, but also consider the `master` branch as well.
