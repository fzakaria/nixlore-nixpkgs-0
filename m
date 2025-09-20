From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 13:31:43 +0000
Message-ID: <444603.rc2365631759@nixpkgs.nixlore.dev>
In-Reply-To: <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev> <444603.patch.4259a9ca28d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#discussion_r2365631759
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-decaf/default.nix
> @@ -20,21 +20,26 @@ stdenv.mkDerivation {
> [...]
>    cmakeFlags = [
>      "-DENABLE_STATIC=NO"
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DBUILD_SHARED_LIBS=ON"
>      "-DENABLE_STRICT=NO"
>    ];
>  
>    meta = with lib; {

Here and in every other derivation: we're moving away from `with lib;` as a result of it capturing `version`. See https://github.com/NixOS/nixpkgs/pull/442800 for an example of how it can go awry. Instead, we make the scope smaller.
