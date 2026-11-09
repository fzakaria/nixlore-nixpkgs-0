From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viddy: use system sqlite
Date: Mon, 09 Nov 2026 21:25:10 +0000
Message-ID: <585402.rc4518161075@nixpkgs.nixlore.dev>
In-Reply-To: <585402.rc4513629604@nixpkgs.nixlore.dev>
References: <585402@nixpkgs.nixlore.dev> <585402.rc4513629604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585402#discussion_r4518161075
X-GitHub-Login: RossSmyth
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

I would recommend not dropping it as within our cargo hook we assert that we will be providing it via pkg-config. The fact that it works without pkg-config is more of a coincidence than anything (the fact that we provide some flags via wrappers and stuff). So if the build script decides to change how it passes flags, it would be well within its right to break us.
