From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: k.14 -> 4-trindemossen-2
Date: Tue, 09 Jun 2026 11:29:34 +0000
Message-ID: <509573.rc3380218932@nixpkgs.nixlore.dev>
In-Reply-To: <509573.rc3374841067@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev> <509573.rc3374841067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573#discussion_r3380218932
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
> @@ -1,47 +1,49 @@
> [...]
> -  inherit pname version;
> +  pname = "hol";
> +  version = "4-${versionBase}";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
> -    sha256 = "6Mc/qsEjzxGqzt6yP6x/1Tmqpwc1UDGlwV1Gl+4pMsY=";
> +    url = "https://github.com/HOL-Theorem-Prover/HOL/releases/download/${versionBase}/hol-${versionBase}.tar.gz";

Just a leftover from earlier. Looking at the proper hol release tarballs, seems like they mostly just remove a bunch of unneeded directories, and then use tools that we run ourselves to generate docs and similar, so we don't actually need anything from them, cloning the repo is fine. Did change the structure of the build phases slightly, basing it off of calibre in that all the actual 'building' is done in the installPhase, as `holdir` seems like a variable that actually changes things.
