From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sope: 5.12.2 -> 5.12.3, apply patch for CVE-2025-53603
Date: Sun, 03 Aug 2025 15:58:13 +0000
Message-ID: <427687.rc2250030167@nixpkgs.nixlore.dev>
In-Reply-To: <427687.patch.4df210289a5f@nixpkgs.nixlore.dev>
References: <427687@nixpkgs.nixlore.dev> <427687.patch.4df210289a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427687#discussion_r2250030167
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
> @@ -25,6 +25,7 @@ clangStdenv.mkDerivation rec {
>  
>    patches = [ ./CVE-2025-53603.patch ];
>  
> +  nativeBuildInputs = lib.optional (libpq != null) [ libpq.pg_config ];

When would you expect `libpq` to be `null?

I think we should just do this unconditionally.
