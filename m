From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mitigate the change of pname/version special value
Date: Thu, 06 Nov 2025 09:52:34 +0000
Message-ID: <458150.rc2498278720@nixpkgs.nixlore.dev>
In-Reply-To: <458150.rc2496313708@nixpkgs.nixlore.dev>
References: <458150@nixpkgs.nixlore.dev> <458150.rc2496313708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458150#discussion_r2498278720
X-GitHub-Login: ShamrockLee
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

IIUC, the current `lib` will go to the `release-25.11` release branch, `lib2511` will be what is on `release-26.05`, and `lib2605` on `release-26.11`. Is that right?
