From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 10:55:34 +0000
Message-ID: <429972.rc2247684987@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2247684987
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # capability dropping, currently mostly for plugins as those get spawned as root
>      # see auditd-plugins(5)
>      "--with-libcap-ng=yes"
> +    "--libexecdir=${placeholder "bin"}/libexec"

The only things that seem to end up there are "Helper scripts to provide legacy auditd service options not directly supported by systemd".

I don't think we use these anywhere - you can probably just set `legacydir` (defaulting to `$(libexecdir)/initscripts/legacy-actions/auditd`) to a tempdir, so it'll get discarded post-build (alongside a comment)

Adding custom handling for this creates the illusion something actually uses this, so I'd rather see it dropped.
