From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeroclaw: add nixos module
Date: Mon, 16 Mar 2026 15:09:18 +0000
Message-ID: <500045.rc2940991251@nixpkgs.nixlore.dev>
In-Reply-To: <500045.rc2936671171@nixpkgs.nixlore.dev>
References: <500045@nixpkgs.nixlore.dev> <500045.rc2936671171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500045#discussion_r2940991251
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
> @@ -23,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-6EVUk+wp3Rjhk/q2htXq41TMD+rGFO0nJbVWNbLWj5U=";
>    };
>  
> +  patches = [ ./serde-default-autonomyconfig.patch ];
> +

I don't think so, they recently merged master into the PRs branch, we will probably get issues with mismatching hashes?
It also seems my patch is not sufficient for version 0.1.8, as there is no default implementation for default_temperature which was added with the latest release. so now I am adding a package bump. Is it okay if I include it here?
