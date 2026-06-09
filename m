From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:13:44 +0000
Message-ID: <525997.rc3378078731@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378078731
X-GitHub-Login: copilot-pull-request-reviewer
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

The `.dist-info` directory name should follow the normalized distribution name (PEP 427): `${pname}` with `-` replaced by `_`, not the import/module name (`fdp_scan_lib`). While `importlib.metadata` can often still find distributions by reading `Name:` from `METADATA`, nonstandard directory naming can break tooling that expects conventional `.dist-info` names. Consider naming it using a normalized `pname` (e.g., `fdp_scan-${version}.dist-info`).
