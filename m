From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: Use kernel make rules
Date: Thu, 22 Oct 2026 08:30:05 +0000
Message-ID: <577223.rc4346159824@nixpkgs.nixlore.dev>
In-Reply-To: <577223.rc4346065599@nixpkgs.nixlore.dev>
References: <577223@nixpkgs.nixlore.dev> <577223.rc4346065599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577223#discussion_r4346159824
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "ena";
>    name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  enableParallelBuilding = true;

I believe it is not the default in the normal stdenv `make` builder.
