From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Thu, 07 May 2026 15:09:27 +0000
Message-ID: <515614.rc3202507486@nixpkgs.nixlore.dev>
In-Reply-To: <515614.rc3177041395@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.rc3177041395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3202507486
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfyaml/package.nix b/pkgs/by-name/li/libfyaml/package.nix
> @@ -51,6 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs test
>    '';
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # Autoconf's thread probe can leak the literal "none required" marker
> +    # into libfyaml.pc on Darwin, which then breaks downstream link steps.

No, the upstream developers i.e. the repo that this package pulls from - https://github.com/pantoniou/libfyaml. (By analogy, nixpkgs is "downstream" of that repo.) See https://en.wikipedia.org/wiki/Upstream_(software_development)

We want to report it there so they fix it properly and nixpkgs doesn't need to carry unnecessary code.
