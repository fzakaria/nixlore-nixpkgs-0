From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Fri, 20 Nov 2026 01:16:58 +0000
Message-ID: <585745.rc4637310473@nixpkgs.nixlore.dev>
In-Reply-To: <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
References: <585745@nixpkgs.nixlore.dev> <585745.patch.0fb742ee1647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585745#discussion_r4637310473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -1,138 +1,141 @@
> [...]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    libuv
> -    libsolv
> -    libcouchbase
> -  ];
> +    env = {
> +      FIDO2_LIB_DIR = "${lib.getLib libfido2-token2}/lib";
> +      T2PIV_LIB_DIR = "${token2-piv-tool}/lib";

We should also use getLib here for consistency
