From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Mon, 25 May 2026 02:32:28 +0000
Message-ID: <522847.rc3295805347@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3293954155@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3293954155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3295805347
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -375,6 +377,10 @@ pipe
>  
>          NIX_LDFLAGS = optionalString hostPlatform.isSunOS "-lm";
>  
> +        NIX_CFLAGS_COMPILE = optionalString (
> +          hostPlatform.isDarwin && langAda
> +        ) "-isysroot ${apple-sdk_15.sdkroot}";

If there are newer patches for GCC on Darwin that improve compatibility with newer SDKs, we should update our patches. (We should also apply them on both x86_64-darwin and aarch64-darwin. That’s what Homebrew does.)
