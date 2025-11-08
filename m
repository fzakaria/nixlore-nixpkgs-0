From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sat, 08 Nov 2025 20:41:11 +0000
Message-ID: <458241.rc2507130109@nixpkgs.nixlore.dev>
In-Reply-To: <458241.rc2504924955@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev> <458241.rc2504924955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#discussion_r2507130109
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -35,22 +37,25 @@ buildPythonPackage rec {
> [...]
>      cffi
>      certifi
>    ];
>  
>    pythonImportsCheck = [ "curl_cffi" ];
>  
> -  nativeCheckInputs = [
> +  nativeCheckInputs = with customPython.pkgs; [

Replaced with a `let`. Thank you so much for catching that. (It was building, so I didn't realize it was incorrect.)
