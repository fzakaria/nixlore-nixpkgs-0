From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hypr*: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 17:16:02 +0000
Message-ID: <537866.rc3514918830@nixpkgs.nixlore.dev>
In-Reply-To: <537866.rc3514882933@nixpkgs.nixlore.dev>
References: <537866@nixpkgs.nixlore.dev> <537866.rc3514882933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537866#discussion_r3514918830
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcursor/package.nix b/pkgs/by-name/hy/hyprcursor/package.nix
> @@ -43,6 +43,9 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
>      "lib"
>    ];
>  
> +  cmakeBuildType = "RelWithDebInfo";

It's pretty convenient, because it means we can provide debug info on-demand without bloating or slowing down the binary. Of course some optimizations might limit the amount of debug info actually available, but it's still really useful.
