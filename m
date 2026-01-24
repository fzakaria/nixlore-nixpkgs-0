From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ada: add simdutf as build input
Date: Sat, 24 Jan 2026 00:21:30 +0000
Message-ID: <482746.rc2723254433@nixpkgs.nixlore.dev>
In-Reply-To: <482746.rc2723144924@nixpkgs.nixlore.dev>
References: <482746@nixpkgs.nixlore.dev> <482746.rc2723144924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482746#discussion_r2723254433
X-GitHub-Login: NickCao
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

That's strange, but if it works it works.
