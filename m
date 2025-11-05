From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mitigate the change of pname/version special value
Date: Wed, 05 Nov 2025 21:56:10 +0000
Message-ID: <458150.rc2496313708@nixpkgs.nixlore.dev>
In-Reply-To: <458150.patch.29153c27e472@nixpkgs.nixlore.dev>
References: <458150@nixpkgs.nixlore.dev> <458150.patch.29153c27e472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458150#discussion_r2496313708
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

What this is saying is that:

- if `lib.trivial.release` is `25.05` or older, then add no attrs
- if `lib.trivial.release` is `25.11` or newer, then:
  - if `pname` is the empty string, set `pname` to null
  - if `version` is the empty string, set `version` to null

As I read it, this becomes a permanent addition, rather than something that disappears once we're past 2505.
