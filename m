From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: Prevent pollution from other Python packages/envs
Date: Mon, 15 Sep 2025 11:28:19 +0000
Message-ID: <428297.rc2348701017@nixpkgs.nixlore.dev>
In-Reply-To: <428297.patch.81c9d2f4bef5@nixpkgs.nixlore.dev>
References: <428297@nixpkgs.nixlore.dev> <428297.patch.81c9d2f4bef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428297#discussion_r2348701017
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
> @@ -119,6 +119,14 @@ py.pkgs.buildPythonApplication rec {
>      less
>    ];
>  
> +  # Prevent breakage when running in a Python environment: https://github.com/NixOS/nixpkgs/issues/47900
> +  makeWrapperArgs = [

I added this comment here to let future readers know what this is about
