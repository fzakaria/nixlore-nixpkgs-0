From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfding: 1.7.1 -> 1.7.2
Date: Tue, 14 Apr 2026 06:15:47 +0000
Message-ID: <509600.rc3077456555@nixpkgs.nixlore.dev>
In-Reply-To: <509600.rc3077350298@nixpkgs.nixlore.dev>
References: <509600@nixpkgs.nixlore.dev> <509600.rc3077350298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509600#discussion_r3077456555
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/frontend.nix b/pkgs/by-name/pd/pdfding/frontend.nix
> @@ -26,19 +28,13 @@ let
> [...]
> -    hash = "sha256-T3Y9eWwBVxGPISZ3EZndAR6mwsq4g67RRCPpoZPuh+0=";
> -  };
> +  pname = "${pdfding.pname}-frontend";
> +  inherit (pdfding) src version;
>  
>    npmDeps = fetchNpmDeps {
>      inherit (finalAttrs) src;
>      name = "pdfding-frontend-${finalAttrs.version}-npm-deps";

Interesting, `name` is usually defined to be `${pname}-${version}` but the current approach is good enough I think.
