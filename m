From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosrl-newt: mark broken for Darwin; fosrl-{newt,olm}: enable __structuredAttrs
Date: Fri, 24 Apr 2026 12:35:45 +0000
Message-ID: <509882.rc3137707663@nixpkgs.nixlore.dev>
In-Reply-To: <509882.patch.cc32c4c44bfc@nixpkgs.nixlore.dev>
References: <509882@nixpkgs.nixlore.dev> <509882.patch.cc32c4c44bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509882#discussion_r3137707663
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
> @@ -33,6 +33,8 @@ buildGoModule (finalAttrs: {
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  __structuredAttrs = true;
> +
>    meta = {
>      description = "Tunneling client for Pangolin";

Looks like it fails on `master` too on Darwin (both aarch64 and x86_64).  And `__darwinAllowLocalNetworking` doesn't fix it.

Mind marking it broken in a separate commit? (You'll need to take stdenv as an argument too.) Alternatively, if someone can verify that it works once the tests are disabled on Darwin, just disabling the tests would be better, I think.

```suggestion
    broken = stdenv.hostPlatform.isDarwin;
    description = "Tunneling client for Pangolin";
```
