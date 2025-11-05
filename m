From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mitigate the change of pname/version special value
Date: Wed, 05 Nov 2025 22:48:01 +0000
Message-ID: <458150.rc2496436503@nixpkgs.nixlore.dev>
In-Reply-To: <458150.rc2496313708@nixpkgs.nixlore.dev>
References: <458150@nixpkgs.nixlore.dev> <458150.rc2496313708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458150#discussion_r2496436503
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

```
nix-repl> lib = import ./lib

nix-repl> lib2511 = lib.extend (self: super: { trivial = super.trivial // { oldestSupportedRelease = 2511; }; })

nix-repl> lib2605 = lib.extend (self: super: { trivial = super.trivial // { oldestSupportedRelease = 2605; }; })

nix-repl> !(lib.oldestSupportedReleaseIsAtLeast 2511)
true

nix-repl> !(lib2511.oldestSupportedReleaseIsAtLeast 2511)
false

nix-repl> !(lib2605.oldestSupportedReleaseIsAtLeast 2511)
false
```
