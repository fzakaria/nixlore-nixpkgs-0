From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:03:39 +0000
Message-ID: <581583.rc4436754334@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.a5192d23fa39@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.a5192d23fa39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436754334
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bic/package.nix b/pkgs/by-name/bi/bic/package.nix
> @@ -58,7 +58,5 @@ stdenv.mkDerivation {
>      homepage = "https://github.com/hexagonal-sun/bic";
>      platforms = lib.platforms.unix;
>      maintainers = with lib.maintainers; [ hexagonal-sun ];
> -    # never built on aarch64-darwin since first introduction in nixpkgs
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;

Can you revert this commit instead (any any that are of the form "never built in Hydra")? That documents that the "decide using Hydra history" isn't a reliable indicator.
