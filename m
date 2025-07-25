From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: patch to fix x86_64-darwin, rust 1.88
Date: Fri, 25 Jul 2025 12:10:37 +0000
Message-ID: <427427.rc2230928623@nixpkgs.nixlore.dev>
In-Reply-To: <427427.rc2230698090@nixpkgs.nixlore.dev>
References: <427427@nixpkgs.nixlore.dev> <427427.rc2230698090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427427#discussion_r2230928623
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
> @@ -23,6 +24,13 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-G9M+1OWp2jlDeSDFagH/YOCdxGQbcru1KFyKEUcMe7g=";
>  
> +  patches =
> +    lib.optional
> +      (lib.hasPrefix "1.88" buildPackages.rustc.version && stdenv.buildPlatform.system == "x86_64-darwin")

Since this is specifically an **x86_64-darwin** compiler / linker bug, I think it would be best to keep the platform condition and drop the rust version condition. In particular, note that rustc 1.89 will be released around Aug 7 and it contains the fix for this compiler / linker bug, but:
- I am not sure when it will enter nixpkgs
- It has been confirmed that the bug is fixed in rustc nightly but no one has really tested it against 1.89 stable (well of course, it hasn't been released yet)
- This PR basically compiles a key dependency (hyper) without optimizations. This will hurt performance, but probably not by that much, so we can keep the patch even for rustc 1.89

One thing I noticed after carefully reading #427072 and the links there-in is that the patch should be conditioned on `hostPlatform` = `x86_64-darwin` instead of the build platform. So how about this:
```suggestion
  patches =
    lib.optional
      (stdenv.hostPlatform.system == "x86_64-darwin")
```
