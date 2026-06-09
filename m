From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:54:58 +0000
Message-ID: <525997.rc3378226527@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3378087102@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3378087102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378226527
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +       "$site/fdp_scan_lib/"
> +    cp fdp-scan-pyo3/fdp_scan_lib/__init__.py \
> +       "$site/fdp_scan_lib/"
> +
> +    # Install minimal .dist-info so importlib.metadata can find the package.
> +    distinfo="$site/fdp_scan_lib-${version}.dist-info"
> +    mkdir -p "$distinfo"
> +    cp ${distInfoMetadata} "$distinfo/METADATA"

Fixed. The `.dist-info` directory is now named after the normalized distribution name: `fdp_scan-${version}.dist-info` and `prototext_codec-${version}.dist-info`, following PEP 427.
