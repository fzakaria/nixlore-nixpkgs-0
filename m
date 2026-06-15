From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: Enable git LFS for pulling the images
Date: Mon, 15 Jun 2026 15:33:05 +0000
Message-ID: <531849.rc3414677363@nixpkgs.nixlore.dev>
In-Reply-To: <531849.patch.e9fd13d95885@nixpkgs.nixlore.dev>
References: <531849@nixpkgs.nixlore.dev> <531849.patch.e9fd13d95885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531849#discussion_r3414677363
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chhoto-url/package.nix b/pkgs/by-name/ch/chhoto-url/package.nix
> @@ -15,6 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      repo = "chhoto-url";
>      tag = finalAttrs.version;
>      hash = "sha256-B6bMuy/EEveYtQtGBO5CNeEUlPK8eQ412k+SwlRPm2M=";
> +    fetchLFS = true;

I'm pretty sure you will also need to update the `hash` here, otherwise subsequent builds will silently keep using the old `src` with broken images, or fail due to a hash mismatch. To get the new hash you can temporarily set the value to the empty string (i.e. `hash = "";`) and then run `nix-build -A chhoto-url.src` which will tell you the correct hash.
