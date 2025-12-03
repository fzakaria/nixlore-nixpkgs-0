From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fix cygwin build
Date: Wed, 03 Dec 2025 18:15:27 +0000
Message-ID: <467538.rc2586157631@nixpkgs.nixlore.dev>
In-Reply-To: <467538.rc2586106665@nixpkgs.nixlore.dev>
References: <467538@nixpkgs.nixlore.dev> <467538.rc2586106665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467538#discussion_r2586157631
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libedit/package.nix b/pkgs/by-name/li/libedit/package.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> -    ./01-cygwin.patch
> +    (if stdenv.hostPlatform.isCygwin then ./01-cygwin-new.patch else ./01-cygwin.patch)

Yeah, this is the ugliest example, because the patch was applied unconditionally.
