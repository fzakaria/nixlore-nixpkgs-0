From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-privacy: patch Python 3.14 incompatibility
Date: Thu, 13 Aug 2026 11:20:25 +0000
Message-ID: <552228.rc3774865883@nixpkgs.nixlore.dev>
In-Reply-To: <552228.patch.0057ba7cf74d@nixpkgs.nixlore.dev>
References: <552228@nixpkgs.nixlore.dev> <552228.patch.0057ba7cf74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552228#discussion_r3774865883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-privacy/package.nix b/pkgs/by-name/gi/git-privacy/package.nix
> @@ -13,39 +13,47 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
>  
> -  build-system = with python3.pkgs; [
> -    setuptools
> -  ];
> +  build-system = with python3.pkgs; [ setuptools ];
> +
> +  postPatch = ''
> +    # https://github.com/EMPRI-DEVOPS/git-privacy/issues/52

I would rather use a patch for this instead
