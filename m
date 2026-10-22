From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Thu, 22 Oct 2026 02:16:53 +0000
Message-ID: <574002.rc4343918508@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.e3e1e8a7e0a7@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.e3e1e8a7e0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4343918508
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
> @@ -184,13 +257,79 @@ makeScopeWithSplicing' {
> [...]
> +            fi
> +
> +            deps_hash=$(${lib.getExe self.prefetch-swiftpm-deps} "$resolved_file")
> +            sed -e "s|$(${lib.getExe' nix "nix-instantiate"} --eval --raw -A $attr_path.swiftpmDeps.vendorStaging.outputHash)|$deps_hash|" --in-place "$package_file"
> +          '';
> +        in
> +        {
> +          attrPath ? null,

unused
