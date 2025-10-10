From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meowhttp: init at 1.0
Date: Fri, 10 Oct 2025 21:01:35 +0000
Message-ID: <450762.rc2422079874@nixpkgs.nixlore.dev>
In-Reply-To: <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
References: <450762@nixpkgs.nixlore.dev> <450762.patch.28400df3e934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450762#discussion_r2422079874
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meowhttp/package.nix b/pkgs/by-name/me/meowhttp/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cmake,
> +  gnumake,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "meowhttp";
> +  version = "1.0";

I think here you can use `v${finalAttrs.version}` but you would have to use `stdenv.mkDerivation (finalAttrs: {})`. Furthermore, this would also make updating the package simpler as you only have to edit the version and then change out the hash.
