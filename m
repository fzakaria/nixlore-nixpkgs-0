From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.44.21 -> 1.46.1
Date: Fri, 27 Nov 2026 06:26:09 +0000
Message-ID: <576559.rc4716327900@nixpkgs.nixlore.dev>
In-Reply-To: <576559.rc4492924079@nixpkgs.nixlore.dev>
References: <576559@nixpkgs.nixlore.dev> <576559.rc4492924079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576559#discussion_r4716327900
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
> @@ -2,92 +2,88 @@
> [...]
> -    };
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "awscli";
> +  version = "1.46.1";
> +  pyproject = true;
>  
> -    pythonRelaxDeps = [
> -      # botocore must not be relaxed

unneeded imo, with newer versions of awscli (including the one this pr updates to), awscli vendors its own internal versions of botocore/boto3, and doesn't actually depend on the external nixpkgs python packages "botocore" and "boto3"
