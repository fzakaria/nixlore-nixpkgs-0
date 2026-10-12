From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] gotosocial: backport 2FA security fix from 0.22.2
Date: Mon, 12 Oct 2026 12:04:27 +0000
Message-ID: <572932.rc4247796105@nixpkgs.nixlore.dev>
In-Reply-To: <572932.patch.52e0128b9045@nixpkgs.nixlore.dev>
References: <572932@nixpkgs.nixlore.dev> <572932.patch.52e0128b9045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572932#discussion_r4247796105
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
> @@ -32,6 +32,10 @@ buildGo125Module (finalAttrs: {
>      hash = "sha256-gemi9t4wTjmCHEXfdXz1X9Q4gcvj/3LMtlrO5UpQ19M=";
>    };
>  
> +  patches = [
> +    ./0001-bugfix-tighten-auth-requirements-for-mustUserFromSes.patch

This patch apply will obviously fail once we upgrade to latest upstream gotosocial, but can you leave a comment to rip this patch out once we do?
