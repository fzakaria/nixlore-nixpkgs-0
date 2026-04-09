From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] implot: 0.16 -> 0.17
Date: Thu, 09 Apr 2026 01:13:03 +0000
Message-ID: <472954.rc3054985019@nixpkgs.nixlore.dev>
In-Reply-To: <472954.patch.ddfc0301a312@nixpkgs.nixlore.dev>
References: <472954@nixpkgs.nixlore.dev> <472954.patch.ddfc0301a312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472954#discussion_r3054985019
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/implot/demos/default.nix b/pkgs/by-name/im/implot/demos/default.nix
> @@ -46,7 +46,12 @@ stdenv.mkDerivation {
> [...]
>  
> -  cmakeFlags = [ (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true) ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-fpermissive";

@wegank a brief explainer comment about how this helps would be nice if you got a spare minute... In any case, thanks for the fix!
