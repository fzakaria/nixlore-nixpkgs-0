From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wheelwizard: 2.3.3 -> 2.3.5
Date: Sat, 14 Feb 2026 19:43:08 +0000
Message-ID: <488782.rc2807844035@nixpkgs.nixlore.dev>
In-Reply-To: <488782.patch.8726be15aaef@nixpkgs.nixlore.dev>
References: <488782@nixpkgs.nixlore.dev> <488782.patch.8726be15aaef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488782#discussion_r2807844035
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/wheelwizard/deps.json b/pkgs/by-name/wh/wheelwizard/deps.json
> @@ -294,6 +294,11 @@
>      "version": "17.13.0",
>      "hash": "sha256-sc2wvyV8cGm1FrNP2GGHEI584RCvRPu15erYCsgw5QY="
>    },
> +  {
> +    "pname": "Microsoft.NETCore.App.Host.win-x64",
> +    "version": "8.0.23",

This type of dependency on a specific SDK version is usually a problem.  This will fail when we update the SDK to 8.0.24.

I'll try to figure out how to remove it and put up a PR...
