From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: pin component versions
Date: Thu, 20 Nov 2025 09:04:11 +0000
Message-ID: <463234.rc2544978778@nixpkgs.nixlore.dev>
In-Reply-To: <463234.patch.791fac1add2b@nixpkgs.nixlore.dev>
References: <463234@nixpkgs.nixlore.dev> <463234.patch.791fac1add2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463234#discussion_r2544978778
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verapdf/package.nix b/pkgs/by-name/ve/verapdf/package.nix
> @@ -12,7 +12,17 @@ maven.buildMavenPackage rec {
> [...]
> +      # By default, veraPDF uses version ranges for some components.
> +      # These versions are pinned to the package version in order to avoid
> +      # non-reproducibility of the maven dependencies.
> +      lib.concatMapStrings (id: " -Dverapdf.${id}.version=${version}") [
> +        "library"
> +        "pdfbox.validation"
> +        "validation"
> +      ];

Just a small nitpick: you could use `lib.concatMapStringsSep " "` instead of relying on a leading space in the string.
