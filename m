From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Wed, 01 Apr 2026 11:06:30 +0000
Message-ID: <504426.rc3021377725@nixpkgs.nixlore.dev>
In-Reply-To: <504426.patch.04acd24d8181@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev> <504426.patch.04acd24d8181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#discussion_r3021377725
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -63,6 +63,21 @@ buildPythonPackage (finalAttrs: {
>        --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
>    '';
>  
> +  mesonFlags = [
> +    # This is required to support CPUs with feature-sets earlier than x86-64-v2
> +    # (before 2009). This will still build optimizations for newer features, but
> +    # allow for importing with older machines. See:

Excellent.
