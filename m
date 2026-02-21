From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knossosnet: 1.3.1 -> 1.3.2, modernize
Date: Sat, 21 Feb 2026 15:28:40 +0000
Message-ID: <489579.rc2836280428@nixpkgs.nixlore.dev>
In-Reply-To: <489579.patch.37059b8e14e5@nixpkgs.nixlore.dev>
References: <489579@nixpkgs.nixlore.dev> <489579.patch.37059b8e14e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489579#discussion_r2836280428
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
> @@ -2,21 +2,23 @@
>    buildDotnetModule,
>    fetchFromGitHub,
>    lib,
> +  stdenv,

`stdenv` is unused.

Also, I think it would be better to rebase `b59c1da` to not include `broken = stdenv.hostPlatform.isDarwin` and in turn also remove it's removal in `985732c`.
