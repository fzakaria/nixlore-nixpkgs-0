From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cplex & oilrush: fix evaluation errors
Date: Sun, 02 Nov 2025 15:40:28 +0000
Message-ID: <457769.rc2484872873@nixpkgs.nixlore.dev>
In-Reply-To: <457769.rc2484868404@nixpkgs.nixlore.dev>
References: <457769@nixpkgs.nixlore.dev> <457769.rc2484868404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457769#discussion_r2484872873
X-GitHub-Login: h0nIg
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

just partially correct, they will be told to

1. enable unfree software (same as before)
2. enable unsupported platforms (because they did not specify src)
3. will see the error message that they need to specify `src` (same as before)

it would be the same if we use `broken = if ....` and `NIXPKGS_ALLOW_BROKEN=true`, what do you think matches most here @wolfgangwalther ?
