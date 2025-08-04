From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: fix some tests
Date: Mon, 04 Aug 2025 20:16:55 +0000
Message-ID: <430864.rc2252499725@nixpkgs.nixlore.dev>
In-Reply-To: <430864.rc2251954670@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev> <430864.rc2251954670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864#discussion_r2252499725
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/auto-patchelf-hook/package.nix b/pkgs/test/auto-patchelf-hook/package.nix
> @@ -100,4 +100,7 @@ stdenv.mkDerivation {
>  
>    doInstallCheck = true;
>    inherit __structuredAttrs;
> +  meta = {
> +    platforms = [ "x86_64-linux" ];
> +  };

No the binary file we download is x86_64 only, and patchelf will complain that there is an architecture mismatch.
