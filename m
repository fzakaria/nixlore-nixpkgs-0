From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] open-vm-tools: fix dlopen path to libguestStoreClient.so.0, fix vm-support script
Date: Thu, 31 Jul 2025 17:39:56 +0000
Message-ID: <429110.rc2246007686@nixpkgs.nixlore.dev>
In-Reply-To: <429110.rc2245993378@nixpkgs.nixlore.dev>
References: <429110@nixpkgs.nixlore.dev> <429110.rc2245993378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429110#discussion_r2246007686
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -149,6 +164,16 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = ''
> +    wrapProgram "$out/bin/vm-support" \
> +      --prefix PATH ':' "${
> +        makeBinPath [
> +          iproute2
> +          pciutils # for lspci

Also I verified that the disk is not full. The `lspci` files are empty:

https://github.com/user-attachments/assets/76d7df98-f2ce-4eb1-aa42-24f6e17ef222
