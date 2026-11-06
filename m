From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] treewide: use cacert setup hook
Date: Fri, 06 Nov 2026 22:18:49 +0000
Message-ID: <582104.rc4498214494@nixpkgs.nixlore.dev>
In-Reply-To: <582104.patch.d6f31049ea1c@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev> <582104.patch.d6f31049ea1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104#discussion_r4498214494
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
> @@ -51,9 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    doInstallCheck = true;
>  
> -  preCheck = ''

When the var was only set in `preCheck`, it's presumably sufficient to add the `cacert` dep only to `nativeCheckInputs` ?

There are a couple of occurrences of this throughout the diff.
