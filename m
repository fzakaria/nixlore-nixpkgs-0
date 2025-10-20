From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.primp: drop, python3Packages.ddgs: replace primp with httpx
Date: Mon, 20 Oct 2025 20:07:30 +0000
Message-ID: <453960.rc2445998099@nixpkgs.nixlore.dev>
In-Reply-To: <453960.rc2445978456@nixpkgs.nixlore.dev>
References: <453960@nixpkgs.nixlore.dev> <453960.rc2445978456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453960#discussion_r2445998099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
> @@ -23,11 +22,23 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # We're removing the HTTP client primp below for security reasons,
> +    # but can use the already included httpx instead.
> +    # Note that while httpx is only used for HTTP/2 by upstream,
> +    # it can handle HTTP/1.1 just fine as well.
> +    ./replace-primp.patch

Can something like [curl-impersonate](https://github.com/lexiforest/curl_cffi) be used for that?
