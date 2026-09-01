From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: unpin buildGo125Module
Date: Tue, 01 Sep 2026 14:14:58 +0000
Message-ID: <558796.rc3905010049@nixpkgs.nixlore.dev>
In-Reply-To: <558796.patch.12c0b0728043@nixpkgs.nixlore.dev>
References: <558796@nixpkgs.nixlore.dev> <558796.patch.12c0b0728043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558796#discussion_r3905010049
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sigsum/package.nix b/pkgs/by-name/si/sigsum/package.nix
> @@ -19,6 +20,22 @@ buildGo125Module (finalAttrs: {
>      hash = "sha256-ZiU5eEI2pKknpjc3HU9EqQu6u1ZD/N7sOD0DyTma0/g=";
>    };
>  
> +  # FIXME: remove in next release
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/sigsum/sigsum-go/commit/f96375480607612154814e0442b3428696cf35f5.patch";

afaik this either needs to be `fetchpatch` instead of `fetchpatch2`, or it needs to have `?full_index=1` added to the end of the urls. otherwise i don't think we can guarantee hash stability. same goes for the two below.
