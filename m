From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmh: adopt package
Date: Thu, 24 Jul 2025 19:52:29 +0000
Message-ID: <427926.rc2229445894@nixpkgs.nixlore.dev>
In-Reply-To: <427926.rc2227949829@nixpkgs.nixlore.dev>
References: <427926@nixpkgs.nixlore.dev> <427926.rc2227949829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427926#discussion_r2229445894
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
> @@ -20,24 +19,28 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace \
> -      sbr/arglist.c \
> -      uip/mhbuildsbr.c \
> -      uip/whatnowsbr.c \
> -      uip/slocal.c \
> -      --replace-fail '"/bin/sh"' '"${runtimeShell}"'
> +  postPatch =

It's a linting decision made by me to remove comments within multi-line strings since editing those comments causes a rebuild despite not making any change to the builder code. 

It's not very consequential in this case but we can imagine what a waste it would be to add comments to a package that causes a mass-rebuild despite only intending to annotate the file.
