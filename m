From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] darwin.sourceRelease: 14.4/15.4/15.6 -> 26.3
Date: Sun, 26 Apr 2026 00:57:19 +0000
Message-ID: <511211.rc3142801947@nixpkgs.nixlore.dev>
In-Reply-To: <511211.patch.25b86489c924@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev> <511211.patch.25b86489c924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211#discussion_r3142801947
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/xn/xnuHeaders/package.nix b/pkgs/os-specific/darwin/by-name/xn/xnuHeaders/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +mkAppleDerivation.override { bootstrapStdenv = stdenv; } {
> +  pname = "xnuHeaders";
> +  releaseName = "xnu";
> +
> +  postPatch = ''
> +    rm bsd/sys/make_symbol_aliasing.sh
> +    substitute ${AvailabilityVersions}/libexec/make_symbol_aliasing.sh bsd/sys/make_symbol_aliasing.sh \
> +      --replace-fail '--threshold $SDKROOT' ""

Is this used for the build or to install into the resulting package? `AvailabilityVersions` here is the version for the host platform, so it’s only correct for the latter.
