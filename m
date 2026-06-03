From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: fix CVE-2026-10275
Date: Wed, 03 Jun 2026 08:26:22 +0000
Message-ID: <527058.rc3346983095@nixpkgs.nixlore.dev>
In-Reply-To: <527058.patch.596480d541f9@nixpkgs.nixlore.dev>
References: <527058@nixpkgs.nixlore.dev> <527058.patch.596480d541f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527058#discussion_r3346983095
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensc/package.nix b/pkgs/by-name/op/opensc/package.nix
> @@ -28,6 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-s/3bIhPGa3+SKjMh0CNgsU3nOkhEaxPTpmEbc6VIn3Q=";
>    };
>  
> +  patches = [
> +    # Fix CVE-2026-10275
> +    (fetchpatch {
> +      url = "https://github.com/OpenSC/OpenSC/commit/814f745b3b6d100295f65f1935edd33d520d33ab.patch";

```suggestion
    (fetchpatch {
      name = "CVE-2026-10275.patch";
      url = "https://github.com/OpenSC/OpenSC/commit/814f745b3b6d100295f65f1935edd33d520d33ab.patch";
```

It helps some scanners to identify that the issue has been fixed.
