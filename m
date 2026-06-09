From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:13:44 +0000
Message-ID: <525997.rc3378078746@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378078746
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +       "$site/prototext_codec_lib/"
> +    cp prototext-pyo3/prototext_codec_lib/__init__.py \
> +       "$site/prototext_codec_lib/"
> +
> +    # Install minimal .dist-info so importlib.metadata can find the package.
> +    distinfo="$site/prototext_codec_lib-${version}.dist-info"
> +    mkdir -p "$distinfo"
> +    cp ${distInfoMetadata} "$distinfo/METADATA"

Same `.dist-info` naming issue as `fdp-scan`: this uses the module name (`prototext_codec_lib`) rather than the normalized distribution name derived from `pname` (`prototext-codec` → `prototext_codec`). Using the normalized distribution name improves compatibility with packaging tools and conventions, even if you keep the minimal METADATA approach.
