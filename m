From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 12:14:42 +0000
Message-ID: <429972.rc2247829043@nixpkgs.nixlore.dev>
In-Reply-To: <429972.rc2247684987@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.rc2247684987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2247829043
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

I proposed https://github.com/linux-audit/audit-userspace/pull/492 upstream, less of a hack than trying to install to a tmpdir here. I'll pick that into https://github.com/NixOS/nixpkgs/pull/429438 once it is merged upstream.
