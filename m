From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Sun, 19 May 2024 17:03:20 +0000
Message-ID: <306159.rc1606069264@nixpkgs.nixlore.dev>
In-Reply-To: <306159.rc1575947112@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.rc1575947112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1606069264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +    pname = "swhkd";
> +    version = "1.2.1-unstable-2024-04-06";
> +
> +    # split-output derivation, since there's a fair amount of associated data for
> +    # pkexec and such.
> +    outputs = [ "bin" "man" "out" ];

True but we require quite some extra code because of the split outputs and removing them would make the module quite a bit simpler and we don't loose much.
