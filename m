From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada: add simdutf as build input
Date: Sat, 24 Jan 2026 00:20:38 +0000
Message-ID: <482746.rc2723252314@nixpkgs.nixlore.dev>
In-Reply-To: <482746.rc2723144924@nixpkgs.nixlore.dev>
References: <482746@nixpkgs.nixlore.dev> <482746.rc2723144924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482746#discussion_r2723252314
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
> @@ -2,28 +2,66 @@
> [...]
>  
>    cmakeFlags = [
>      # uses CPM that requires network access
>      (lib.cmakeBool "ADA_TOOLS" false)
> -    (lib.cmakeBool "ADA_TESTING" false)
> +    (lib.cmakeBool "ADA_TESTING" finalAttrs.doCheck)
> +    (lib.cmakeBool "ADA_USE_SIMDUTF" true)
> +    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)

It's already there: https://github.com/NixOS/nixpkgs/blob/024ee77b444a670b3665ca0a35fa2dcad185d409/pkgs/by-name/ad/ada/package.nix#L42-L43
