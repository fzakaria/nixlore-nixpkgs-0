From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink1-tool: support darwin
Date: Mon, 29 Jun 2026 09:06:42 +0000
Message-ID: <530303.rc3490502976@nixpkgs.nixlore.dev>
In-Reply-To: <530303.patch.8bb89f4fad6e@nixpkgs.nixlore.dev>
References: <530303@nixpkgs.nixlore.dev> <530303.patch.8bb89f4fad6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530303#discussion_r3490502976
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blink1-tool/package.nix b/pkgs/by-name/bl/blink1-tool/package.nix
> @@ -35,14 +39,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    hardeningDisable = [ "format" ];
>  
> +  preInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''

I think it is better to patch Makefile:205:
`INSTALL = install -D`
