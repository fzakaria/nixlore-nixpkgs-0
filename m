From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] android-cli: 1.0.15498356 -> 1.1.16717390, +platform:aarch64-linux
Date: Wed, 28 Oct 2026 22:12:16 +0000
Message-ID: <579676.rc4406630956@nixpkgs.nixlore.dev>
In-Reply-To: <579676.patch.f323e437c9ea@nixpkgs.nixlore.dev>
References: <579676@nixpkgs.nixlore.dev> <579676.patch.f323e437c9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579676#discussion_r4406630956
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
> @@ -39,6 +43,10 @@ stdenv.mkDerivation (finalAttrs: {
>      autoPatchelfHook
>    ];
>  
> +  buildInputs = lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [

there is a preference to use is* predicates instead of string comparison
https://nixos.org/manual/nixpkgs/unstable/#ssec-cross-platform-parameters

> is*
> 
>     These predicates are defined in lib.systems.inspect, and slapped onto every platform. They are superior to the ones in stdenv as they force the user to be explicit about which platform they are inspecting. Please use these instead of those
