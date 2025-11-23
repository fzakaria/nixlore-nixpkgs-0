From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbootxyz-efi: Add aarch64 blob and updater script
Date: Sun, 23 Nov 2025 13:08:20 +0000
Message-ID: <449660.rc2554066576@nixpkgs.nixlore.dev>
In-Reply-To: <449660.rc2553767775@nixpkgs.nixlore.dev>
References: <449660@nixpkgs.nixlore.dev> <449660.rc2553767775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449660#discussion_r2554066576
X-GitHub-Login: Bert-Proesmans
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

Removed the meta block. I derped and iterpreted the documentation (https://github.com/NixOS/nixpkgs/blob/944f4655da34fe31633d223006103176bc93eb9f/doc/stdenv/meta.chapter.md) to apply the attrset to derivations (wrong) instead of packages.
