From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: fix startup crash on Python 3.14
Date: Mon, 14 Sep 2026 21:32:37 +0000
Message-ID: <563344.rc4009797838@nixpkgs.nixlore.dev>
In-Reply-To: <563344.patch.00e0f5204622@nixpkgs.nixlore.dev>
References: <563344@nixpkgs.nixlore.dev> <563344.patch.00e0f5204622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563344#discussion_r4009797838
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -157,6 +158,15 @@ python3Packages.buildPythonApplication {
> [...]
>        hash = "sha256-tNYccuwrcx5WCe7ULk8r8J6MVcUytGspiW64zAvO0qI=";
>      })
> +    # Python 3.14 removed urllib.request.URLopener. Remove references to it until
> +    # upstream updates the code accordingly.
> +    # See https://bugs.launchpad.net/hplip/+bug/2115046 and
> +    # https://bugs.launchpad.net/ubuntu/+source/hplip/+bug/2146570
> +    (fetchpatch {
> +      name = "hplip-no-urlopener.patch";

No need to specify name in this case as the one derived from url is good.
