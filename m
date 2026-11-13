From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-nu: fix build by using system libs
Date: Fri, 13 Nov 2026 16:59:31 +0000
Message-ID: <587634.rc4566216515@nixpkgs.nixlore.dev>
In-Reply-To: <587634.rc4565096024@nixpkgs.nixlore.dev>
References: <587634@nixpkgs.nixlore.dev> <587634.rc4565096024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587634#discussion_r4566216515
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
> @@ -20,10 +24,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-RkwvHB6IanfAoQVdeDqdRR+mvClj7KZufpy+kXGN/yE=";
>  
> -  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
> +  env = {
> +    LIBGIT2_NO_VENDOR = 1;
> +  };

You are right, just tested it, thanks. When was this changed introduced? Nevermind, it was #537108
