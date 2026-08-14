From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mkSignedPackages: init
Date: Fri, 14 Aug 2026 07:28:31 +0000
Message-ID: <549373.rc3781901286@nixpkgs.nixlore.dev>
In-Reply-To: <549373.rc3724482909@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev> <549373.rc3724482909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373#discussion_r3781901286
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/signed-packages/by-name/fw/fwupd-efi-signed/package.nix b/pkgs/misc/signed-packages/by-name/fw/fwupd-efi-signed/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  stdenvNoCC,
> +  lndir,
> +  authenticodeCheckHook,
> +  fwupd-efi,
> +  autopen,
> +  uefiSigningKey,
> +  uefiCertificate,

This is mechanically checked, FWIW:

https://github.com/NixOS/nixpkgs/blob/d7d3f0dece407fad06adcaa8b6abe82f2eabe180/pkgs/misc/signed-packages/default.nix#L53

I agree that it might be nice to have an abstraction here that bundles the certificate and signing key; the lack of a good universal term for it like “key pair” for raw keys is probably the main reason I didn’t try :) I think “identity” gets some use, but it feels a little vague. I suppose something like the unwieldy “certified signing key” would be an option.

However, the two do have fairly different statuses here, as we want to expose `uefiCertificate` publicly in the scope, but *not* `uefiSigningKey` (because we don’t want packages outside the scope to be signing things). So this is comparable to having separate `.crt` and `.key` files for a TLS server, as opposed to a bundled `.p12`… the ergonomics would be nicer to combine them but not sure if the conceptual clarity would suffer as a result.
