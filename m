From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viceroy: fix build and use system zstd
Date: Tue, 20 Oct 2026 18:17:54 +0000
Message-ID: <576484.rc4328591149@nixpkgs.nixlore.dev>
In-Reply-To: <576484.rc4328576666@nixpkgs.nixlore.dev>
References: <576484@nixpkgs.nixlore.dev> <576484.rc4328576666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576484#discussion_r4328591149
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viceroy/package.nix b/pkgs/by-name/vi/viceroy/package.nix
> @@ -19,6 +21,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-dkoKFEeM6DI6Iaypgexa18YjoLySnIX1YfUItySx1Q0=";
>  
> +  postPatch = ''
> +    substituteInPlace src/lib.rs \
> +      --replace-fail '#![cfg_attr(not(debug_assertions), deny(warnings))]' ""
> +  '';

atm this is probably the easiest way

we can file an upstream issue to have fastly address it
