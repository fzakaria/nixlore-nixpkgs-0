From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 11:06:06 +0000
Message-ID: <429972.rc2247701659@nixpkgs.nixlore.dev>
In-Reply-To: <429972.rc2247684987@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.rc2247684987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2247701659
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # capability dropping, currently mostly for plugins as those get spawned as root
>      # see auditd-plugins(5)
>      "--with-libcap-ng=yes"
> +    "--libexecdir=${placeholder "bin"}/libexec"

removing them is fair enough.
However:
https://github.com/linux-audit/audit-userspace/blob/4ade1466f91dad3c33b2d92596ef8385f3bc5571/init.d/Makefile.am#L60-L66
Our `DESTDIR` is not empty, so that concatenation will break. It might be easier to patch it out, or provide a flag upstream to disable installation of legacy scripts. I can look into that if you want.
