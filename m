From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfreeaptx: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 11:45:39 +0000
Message-ID: <595717.rc4810785898@nixpkgs.nixlore.dev>
In-Reply-To: <595717.patch.811ae97429a0@nixpkgs.nixlore.dev>
References: <595717@nixpkgs.nixlore.dev> <595717.patch.811ae97429a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595717#discussion_r4810785898
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfreeaptx/package.nix b/pkgs/by-name/li/libfreeaptx/package.nix
> @@ -22,8 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      substituteInPlace Makefile \
> -      --replace '-soname' '-install_name' \
> -      --replace 'lib$(NAME).so' 'lib$(NAME).dylib'
> +      --replace-fail '-soname' '-install_name' \

Did you check (on Darwin) that these are still valid replacements?
