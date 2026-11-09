From: "desmitry" <desmitry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: use system sqlite
Date: Mon, 09 Nov 2026 14:27:39 +0000
Message-ID: <585402.rc4513812894@nixpkgs.nixlore.dev>
In-Reply-To: <585402.rc4513629604@nixpkgs.nixlore.dev>
References: <585402@nixpkgs.nixlore.dev> <585402.rc4513629604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585402#discussion_r4513812894
X-GitHub-Login: desmitry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viddy/package.nix b/pkgs/by-name/vi/viddy/package.nix
> @@ -18,6 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-P+TtxV2kuHeBHr8GQeJ0VWPkjimfcAtBUFt0z79ML6A=";
>  
> +  nativeBuildInputs = [ pkg-config ];
> +

Thanks, confirmed: it builds and links the system sqlite on master with just `buildInputs = [ sqlite ];`. Dropped `pkg-config` in 7971cbbd.
