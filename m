From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] commandbox: init at 6.2.1
Date: Tue, 09 Dec 2025 01:35:32 +0000
Message-ID: <468885.rc2600736489@nixpkgs.nixlore.dev>
In-Reply-To: <468885.patch.7a4d2af9c20b@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev> <468885.patch.7a4d2af9c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885#discussion_r2600736489
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "commandbox";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://downloads.ortussolutions.com/ortussolutions/commandbox/${version}/commandbox-bin-${version}.zip";
> +    sha256 = "sha256-2+KvhdKhP2u1YqLN28AA2n4cdPQp4wgaOrpgqS7JFp8=";
> +    stripRoot = false;
> +  };

```suggestion
  src = fetchzip {
    url = "https://downloads.ortussolutions.com/ortussolutions/commandbox/${version}/commandbox-bin-${version}.zip";
    hash = "sha256-2+KvhdKhP2u1YqLN28AA2n4cdPQp4wgaOrpgqS7JFp8=";
    stripRoot = false;
  };
```
The package should also be built from source via `fetchFromGitHub`: https://github.com/Ortus-Solutions/commandbox

Or if that's not possible/too difficult, the package should be renamed `commandbox-bin` and `meta.sourceProvenance` should be set. Nearly everything that has a source available *really* should be built instead of using a prebuilt binary, though.
