From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-nu: fix build by using system libs
Date: Fri, 13 Nov 2026 15:18:13 +0000
Message-ID: <587634.rc4565096024@nixpkgs.nixlore.dev>
In-Reply-To: <587634.patch.928d3a1ce7df@nixpkgs.nixlore.dev>
References: <587634@nixpkgs.nixlore.dev> <587634.patch.928d3a1ce7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587634#discussion_r4565096024
X-GitHub-Login: ethancedwards8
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

we actually dont need this - buildRustPackage automatically sets this now
