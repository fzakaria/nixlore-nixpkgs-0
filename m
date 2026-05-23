From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-annex-remote-dbx: switch to pyproject
Date: Sat, 23 May 2026 09:58:28 +0000
Message-ID: <522850.rc3292553297@nixpkgs.nixlore.dev>
In-Reply-To: <522850.patch.feeefe497dd1@nixpkgs.nixlore.dev>
References: <522850@nixpkgs.nixlore.dev> <522850.patch.feeefe497dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522850#discussion_r3292553297
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-annex-remote-dbx/package.nix b/pkgs/by-name/gi/git-annex-remote-dbx/package.nix
> @@ -1,23 +1,24 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-a1mCLFd9fykzX3BxQBsOe6oPUzQjAzyfxExFlXCOAvQ=";
>    };
>  
> -  propagatedBuildInputs = [
> +  build-system = [ python3Packages.setuptools ];
> +
> +  dependencies = with python3Packages; [

I think we should rather import the dependencies than `python3Packages`, which gives the opportunity to the user to overwrite them!
