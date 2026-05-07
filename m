From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Thu, 07 May 2026 15:04:20 +0000
Message-ID: <515614.rc3202458450@nixpkgs.nixlore.dev>
In-Reply-To: <515614.rc3177041395@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.rc3177041395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3202458450
X-GitHub-Login: philocalyst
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

Was putting this off because I'm a bit embarassed, what is upstream? Like the discourse?
