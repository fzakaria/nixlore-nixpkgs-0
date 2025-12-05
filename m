From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: fix cygwin build
Date: Fri, 05 Dec 2025 20:05:59 +0000
Message-ID: <468178.rc2593842714@nixpkgs.nixlore.dev>
In-Reply-To: <468178.rc2593800741@nixpkgs.nixlore.dev>
References: <468178@nixpkgs.nixlore.dev> <468178.rc2593800741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468178#discussion_r2593842714
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lowdown/package.nix b/pkgs/by-name/lo/lowdown/package.nix
> @@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
>      sha512 = "649a508b7727df6e7e1203abb3853e05f167b64832fd5e1271f142ccf782e600b1de73c72dc02673d7b175effdc54f2c0f60318208a968af9f9763d09cf4f9ef";
>    };
>  
> +  # https://github.com/kristapsdz/lowdown/pull/171
> +  patches = lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;

I haven't really been doing that because I was worried about the maintenance burden for an obscure platform.  I can change them all over though.
