From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] angr-management: 9.2.154 -> 10.0.4
Date: Sat, 17 Oct 2026 22:53:45 +0000
Message-ID: <554851.rc4304857707@nixpkgs.nixlore.dev>
In-Reply-To: <554851.patch.ed3c38135972@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev> <554851.patch.ed3c38135972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851#discussion_r4304857707
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -1,112 +1,178 @@
> [...]
> +    hash = "sha256-kVDd3sXTyGZPPXg5rFZZqfC3UNqq6AxxHoZdhzMBKyo=";
>    };
>  
> -  pythonRelaxDeps = [ "capstone" ];
> +  pythonRelaxDeps = [
> +    "cxxheaderparser"
> +    "lmdb"
> +  ];

I think this is worth doing, rather than upgrading these packages as well as part of this PR.

I briefly tried upgrading each, but it leads to other packages in nixpkgs being marked broken (some of which might already be broken on master). This increase in scope probably isn't worthwhile for this already large PR.
