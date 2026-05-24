From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sun, 24 May 2026 09:10:34 +0000
Message-ID: <523462.rc3294174231@nixpkgs.nixlore.dev>
In-Reply-To: <523462.patch.62e65ad348ef@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.patch.62e65ad348ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3294174231
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scx-loader/package.nix b/pkgs/by-name/sc/scx-loader/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-5OvdtW/Li+ubHDBSKe2ssE9ZyNSCcxNFSJffzxQ9WMk=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  postInstall = ''
> +    VENDOR_PREFIX="" VENDOR_DATADIR="/share" cargo xtask install --destdir $out

```suggestion
    export VENDOR_PREFIX=""
    export VENDOR_DATADIR="/share"
    $out/bin/xtask install --destdir $out
```
