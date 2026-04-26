From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakasi: fix Darwin build by setting `-std=gnu17`
Date: Sun, 26 Apr 2026 01:12:00 +0000
Message-ID: <512935.rc3142814542@nixpkgs.nixlore.dev>
In-Reply-To: <512935.rc3142790350@nixpkgs.nixlore.dev>
References: <512935@nixpkgs.nixlore.dev> <512935.rc3142790350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512935#discussion_r3142814542
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakasi/package.nix b/pkgs/by-name/ka/kakasi/package.nix
> @@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
>  
> +  configureFlags = [ "CFLAGS=-std=gnu17" ];
> +
>    env = lib.optionalAttrs (!stdenv.cc.isClang) {
>      NIX_CFLAGS_COMPILE = "-std=gnu17";

No you're right, I missed that.
