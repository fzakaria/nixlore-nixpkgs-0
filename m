From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: only create one derivation for mes sources
Date: Wed, 13 May 2026 17:52:45 +0000
Message-ID: <519568.rc3236378221@nixpkgs.nixlore.dev>
In-Reply-To: <519568.patch.2351a8df54be@nixpkgs.nixlore.dev>
References: <519568@nixpkgs.nixlore.dev> <519568.patch.2351a8df54be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519568#discussion_r3236378221
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
> @@ -254,39 +259,33 @@ let
> [...]
> +        mkdir ''${out}
> +        cd ''${out}
> +        ${CC} -c ${srcPrefix}/lib/linux/${arch}-mes-mescc/crt1.c
> +      '';
>  
> -  archive = out: sources: "catm ${out} ${lib.concatMapStringsSep " " (getRes ".o") sources}";
> -  sourceArchive = out: sources: "catm ${out} ${lib.concatMapStringsSep " " (getRes ".s") sources}";
> +  # crt1 = compile "/lib/linux/${arch}-mes-mescc/crt1.c";

Lets clean up this comment
