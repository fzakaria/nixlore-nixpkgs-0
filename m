From: "jonasfa" <jonasfa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] android-cli: 1.0.15498356 -> 1.1.16717390, +platform:aarch64-linux
Date: Wed, 28 Oct 2026 22:51:13 +0000
Message-ID: <579676.rc4406922806@nixpkgs.nixlore.dev>
In-Reply-To: <579676.rc4406630956@nixpkgs.nixlore.dev>
References: <579676@nixpkgs.nixlore.dev> <579676.rc4406630956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579676#discussion_r4406922806
X-GitHub-Login: jonasfa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
> @@ -39,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>      autoPatchelfHook
>    ];
>  
> +  buildInputs = lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [

@kirillrdy thank you! I've replaced the string comparison with the `is*` predicates.
