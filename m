From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: Prevent pollution from other Python packages/envs
Date: Mon, 25 Aug 2025 21:36:46 +0000
Message-ID: <428297.rc2299194465@nixpkgs.nixlore.dev>
In-Reply-To: <428297.patch.81c9d2f4bef5@nixpkgs.nixlore.dev>
References: <428297@nixpkgs.nixlore.dev> <428297.patch.81c9d2f4bef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428297#discussion_r2299194465
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
> @@ -118,6 +118,11 @@ py.pkgs.buildPythonApplication rec {
>      less
>    ];
>  
> +  makeWrapperArgs = [
> +    "--unset NIX_PYTHONPATH"

Each argument should be a separate string (to avoid issues when templating or escaping strings).
