From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Mon, 13 Jul 2026 05:16:10 +0000
Message-ID: <541155.rc3568193007@nixpkgs.nixlore.dev>
In-Reply-To: <541155@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3568193007
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix
> @@ -19,6 +19,7 @@
>    brial,
>    cliquer,
>    eclib,
> +  eclibEnabled ? !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),

Looks like eclib builds on darwin? https://hydra.nixos.org/job/nixpkgs/unstable/eclib.aarch64-darwin
