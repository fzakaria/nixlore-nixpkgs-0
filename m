From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:16:24 +0000
Message-ID: <525997.rc3378087102@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378087102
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

The `.dist-info` directory name is based on the module directory (`fdp_scan_lib`) rather than the distribution name (`pname` / `Name:` in METADATA, i.e. `fdp-scan`). While `importlib.metadata` may still find the distribution by scanning metadata, naming the directory after the normalized distribution (`fdp_scan-${version}.dist-info`) improves compatibility with tooling and avoids confusion when multiple distributions are installed. Recommend basing this on normalized `pname` (PEP 427 normalization: non-alphanumerics to `_`).
