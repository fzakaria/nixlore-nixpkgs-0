From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbootxyz-efi: Add aarch64 blob and updater script
Date: Sun, 23 Nov 2025 04:33:45 +0000
Message-ID: <449660.rc2553767775@nixpkgs.nixlore.dev>
In-Reply-To: <449660.patch.50342eea44d0@nixpkgs.nixlore.dev>
References: <449660@nixpkgs.nixlore.dev> <449660.patch.50342eea44d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449660#discussion_r2553767775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbootxyz-efi/package.nix b/pkgs/by-name/ne/netbootxyz-efi/package.nix
> @@ -2,30 +2,50 @@
> [...]
> +      platformMap ? ${stdenv.hostPlatform.system}
> +    ) "Unsupported system: ${stdenv.hostPlatform.system}";
> +    fetchurl {
> +      inherit (platformMap.${stdenv.hostPlatform.system}) url hash;
> +      meta = {
> +        inherit version;
> +        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +      };

```suggestion
```
Setting meta twice just makes it hard to allow it on a package by package basis.
