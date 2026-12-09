From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.17.3 -> 0.17.7
Date: Wed, 09 Dec 2026 17:05:49 +0000
Message-ID: <599708.rc4860471638@nixpkgs.nixlore.dev>
In-Reply-To: <599708.patch.3ace44fb762c@nixpkgs.nixlore.dev>
References: <599708@nixpkgs.nixlore.dev> <599708.patch.3ace44fb762c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599708#discussion_r4860471638
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209170549.Sao_g_sR5Y_tYnpba4qqg8JHA3fYVa4STsO4X2ngu60@z>

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -127,6 +127,8 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
>        install -m444 -Dt $out/share/applications assets/neovide.desktop
>      '';
>  
> +  __darwinAllowLocalNetworking = true;

A short comment here would help: the bridge::session tests bind a TCP listener on 127.0.0.1:0, and the darwin sandbox blocks that without this attribute. Otherwise someone may drop the line later. Not blocking.
