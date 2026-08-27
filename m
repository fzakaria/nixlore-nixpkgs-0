From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mkSignedPackages: init
Date: Thu, 27 Aug 2026 18:41:37 +0000
Message-ID: <549373.rc3874818971@nixpkgs.nixlore.dev>
In-Reply-To: <549373.rc3724482909@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev> <549373.rc3724482909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373#discussion_r3874818971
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

I played around with trying to unify these into a single object; although it saves a little boilerplate in the `mkSignedPe` callers, I think it’s probably the wrong way to go for now.

We want the certificate sans the signing key to be a derivation; either a certified key pair has to be a derivation that can “override itself” to remove the signing key (while retaining the same derivation hash), or a certified key pair is just an attribute set containing a signing key and a certificate derivation, which means that the semantics of `passthru` and `meta` get more awkward and we can’t use `overrideMkDerivation` like everything else does, which makes the mental model of certificates and keys as store objects less smooth.

It’s true that whenever we use `uefiSigningKey` we almost certainly need the `uefiCertificate`, but trying to couple the two together when they have very different privacy expectations seems to be a net increase in awkwardness. There’s more common boilerplate in the signed packages here than I’d like, but I think that it’ll be best to see how that shakes out when adding support for signed kernel images, external Microsoft shim signatures, etc. to get a better idea of what redundancy can be effectively reduced.
