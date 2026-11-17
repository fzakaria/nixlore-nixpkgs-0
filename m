From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnstat: add withImageOutput option
Date: Tue, 17 Nov 2026 13:22:50 +0000
Message-ID: <589375.rc4600158806@nixpkgs.nixlore.dev>
In-Reply-To: <589375.patch.9efa7566347b@nixpkgs.nixlore.dev>
References: <589375@nixpkgs.nixlore.dev> <589375.patch.9efa7566347b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589375#discussion_r4600158806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vn/vnstat/package.nix b/pkgs/by-name/vn/vnstat/package.nix
> @@ -31,11 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> +  configureFlags = lib.optional (!withImageOutput) "--disable-image-output";

Please use lib.enableFeature
