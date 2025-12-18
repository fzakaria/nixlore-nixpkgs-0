From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: modernize
Date: Thu, 18 Dec 2025 15:44:53 +0000
Message-ID: <471596.rc2631606898@nixpkgs.nixlore.dev>
In-Reply-To: <471596.rc2627462705@nixpkgs.nixlore.dev>
References: <471596@nixpkgs.nixlore.dev> <471596.rc2627462705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471596#discussion_r2631606898
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splix/package.nix b/pkgs/by-name/sp/splix/package.nix
> @@ -2,41 +2,38 @@
> [...]
>      pname = "splix-color-profiles";
> -    version = "unstable-2007-06-25";
> +    version = "0-unstable-2007-06-25";
>  
> -    src = fetchurl {
> -      url = "http://splix.ap2c.org/samsung_cms.tar.bz2";
> -      sha256 = "1156flics5m9m7a4hdmcc2nphbdyary6dfmbcrmsp9xb7ivsypdl";
> +    src = fetchzip {

> The former is less likely to change the hash

Interesting, I haven't heard about this before. Do you have a reference to a case where this happened?

> This is to better reflect that the source file should be extracted.

I agree in principle, however, for this PR I'd prefer we leave the fetchurl, as well as the `sha256 = ...` unchanged:

We are already changing the source url, and so if the hash stays unchanged, we can have full confidence that the mirror has the same file and we're not sneaking in an altered version as part of the mirror change.
