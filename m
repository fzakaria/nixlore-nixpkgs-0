From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cplex & oilrush: fix evaluation errors
Date: Mon, 03 Nov 2025 11:36:37 +0000
Message-ID: <457769.rc2486177725@nixpkgs.nixlore.dev>
In-Reply-To: <457769.rc2484868404@nixpkgs.nixlore.dev>
References: <457769@nixpkgs.nixlore.dev> <457769.rc2484868404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457769#discussion_r2486177725
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -177,7 +177,7 @@ stdenv.mkDerivation rec {
>      mainProgram = "cplex";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = if releasePath == null then [ ] else [ "x86_64-linux" ];

The problem is that nobody expects to get to useful information after enabling unsupported platforms.

I think this needs `meta.problems`: https://github.com/NixOS/rfcs/pull/127
