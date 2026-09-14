From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] weblate: 2026.6.1 -> 2026.9
Date: Mon, 14 Sep 2026 20:51:59 +0000
Message-ID: <540351.rc4009483819@nixpkgs.nixlore.dev>
In-Reply-To: <540351.patch.efcdbdf97bfd@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev> <540351.patch.efcdbdf97bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351#discussion_r4009483819
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicode-segmentation-rs/default.nix b/pkgs/development/python-modules/unicode-segmentation-rs/default.nix
> @@ -2,29 +2,39 @@
> [...]
>    };
>  
> -  postPatch = ''
> -    ln -s '${./Cargo.lock}' Cargo.lock
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/WeblateOrg/unicode-segmentation-rs/commit/cf13e4ef688a3ab512f4f0edb78a939e991a0648.patch";

```suggestion
      name = "include-lockfile.patch";
      url = "https://github.com/WeblateOrg/unicode-segmentation-rs/commit/cf13e4ef688a3ab512f4f0edb78a939e991a0648.patch";
```
