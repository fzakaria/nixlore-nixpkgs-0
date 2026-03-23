From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.python-etcd: fix build
Date: Mon, 23 Mar 2026 17:27:46 +0000
Message-ID: <502240.rc2976491010@nixpkgs.nixlore.dev>
In-Reply-To: <502240.rc2972613516@nixpkgs.nixlore.dev>
References: <502240@nixpkgs.nixlore.dev> <502240.rc2972613516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502240#discussion_r2976491010
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
> @@ -25,7 +26,12 @@ buildPythonPackage {
>      hash = "sha256-osiSeBdZBT3w9pJUBxD7cI9/2T7eiyj6M6+87T8bTj0=";
>    };
>  
> -  patches = [ ./remove-getheader-usage.patch ];
> +  patches = [
> +    ./remove-getheader-usage.patch
> +  ]
> +  ++ lib.optionals (python.pythonAtLeast "3.14") [

No idea. I just looked thru `python314.passthru` and found `pythonAtLeast` (hooray repl). Never used it, seems to do the job... I don't mind changing you if you don't like this of course.
