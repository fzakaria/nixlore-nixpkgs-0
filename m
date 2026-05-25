From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Mon, 25 May 2026 01:28:23 +0000
Message-ID: <523139.rc3295695198@nixpkgs.nixlore.dev>
In-Reply-To: <523139.rc3295211622@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.rc3295211622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295695198
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
> @@ -22,10 +23,9 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "mvfst";
> -  version = "2026.01.19.00";
> +  version = "2026.05.18.00";
>  
>    outputs = [
> -    "bin"

Did some investigation and they are now behind a `BUILD_TOOLS` cmake flag: https://github.com/facebook/mvfst/commit/3e80c405379d3b2ddaa4ff24f8149081ae554acb

I only removed this as a hack to get through the other updates faster and accidentally left it in 😅
