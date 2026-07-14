From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: fix build with LLVM 21
Date: Tue, 14 Jul 2026 18:51:05 +0000
Message-ID: <541607.rc3581791087@nixpkgs.nixlore.dev>
In-Reply-To: <541607.rc3581441408@nixpkgs.nixlore.dev>
References: <541607@nixpkgs.nixlore.dev> <541607.rc3581441408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541607#discussion_r3581791087
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -34,6 +34,7 @@
>  
>  let
>    inherit (stdenv) hostPlatform;
> +  rustc = rustPlatform.callPackage ({ rustc }: rustc) { };

`nix eval nixpkgs#rustPlatform.rust.rustc.version` gives a warning.
