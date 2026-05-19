From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendkim: fix CVEs
Date: Tue, 19 May 2026 11:29:04 +0000
Message-ID: <517633.rc3265896990@nixpkgs.nixlore.dev>
In-Reply-To: <517633.patch.7c3b0c71f635@nixpkgs.nixlore.dev>
References: <517633@nixpkgs.nixlore.dev> <517633.patch.7c3b0c71f635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517633#discussion_r3265896990
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
> @@ -24,6 +25,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # TODO: remove when is merge
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/trusteddomainproject/OpenDKIM/pull/260
> +      name = "CVE-2020-35766.patch";
> +      url = "https://github.com/trusteddomainproject/OpenDKIM/commit/a3113fa58bcf21c5a59658c8953894065159e6a1.patch";
> +      hash = "sha256-R41wtdm4cCIWNpKgaX3e3P7BetbnTfTY9gAZoFls9HI=";
> +    })

Did you write this yourself, and do any other distros use this patch? [Fedora uses the CVE-2022 patch](https://src.fedoraproject.org/rpms/opendkim/blob/rawhide/f/opendkim-CVE-2022-48521-fix.patch), but I couldn't find this one anywhere. I'm not sure the vulnerability is even severe enough to warrant patching (also see the discussion in https://github.com/trusteddomainproject/OpenDKIM/issues/113), other distros don't seem to think so at least.
