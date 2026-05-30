From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libr3: migrate to pcre2 and modernize
Date: Sat, 30 May 2026 22:13:32 +0000
Message-ID: <526145.rc3329390768@nixpkgs.nixlore.dev>
In-Reply-To: <526145.patch.390fa4c07b19@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev> <526145.patch.390fa4c07b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145#discussion_r3329390768
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
> @@ -25,14 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [ check ];
> -  propagatedBuildInputs = [ pcre ];
> +  propagatedBuildInputs = [ pcre2 ];

I'm surprised propagating is required. Can you downgrade to `buildInputs` and test if this breaks consumers?
