From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer: add new options to customize sd-card image creation
Date: Tue, 21 Oct 2025 23:01:27 +0000
Message-ID: <450774.rc2449926794@nixpkgs.nixlore.dev>
In-Reply-To: <450774.patch.f5ae72b1c104@nixpkgs.nixlore.dev>
References: <450774@nixpkgs.nixlore.dev> <450774.patch.f5ae72b1c104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450774#discussion_r2449926794
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -254,11 +277,11 @@ in
> [...]
>  
> -          root_fs=${rootfsImage}
> +          root_fs=${config.sdImage.rootImage}
>            ${lib.optionalString config.sdImage.compressImage ''
>              root_fs=./root-fs.img
>              echo "Decompressing rootfs image"
> -            zstd -d --no-progress "${rootfsImage}" -o $root_fs
> +            zstd -d --no-progress "${config.sdImage.rootImage}" -o $root_fs

```suggestion
            zstd -d --no-progress "${config.sdImage.rootFilesystemImage}" -o $root_fs
```
