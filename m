From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.primp: drop, python3Packages.ddgs: replace primp with httpx
Date: Mon, 20 Oct 2025 20:00:40 +0000
Message-ID: <453960.rc2445983128@nixpkgs.nixlore.dev>
In-Reply-To: <453960.rc2445978456@nixpkgs.nixlore.dev>
References: <453960@nixpkgs.nixlore.dev> <453960.rc2445978456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453960#discussion_r2445983128
X-GitHub-Login: niklaskorz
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

I don't think upstream will accept it, but it's worth a try. For context, the reason upstream is using primp in the first place is that they are applying a lot of hacks (at the TLS level too) to make it appear like a regular browser to bypass crawler/scraper restrictions.
