From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: enable strictDeps, add versionCheckHook, add manpages
Date: Sun, 24 May 2026 20:50:36 +0000
Message-ID: <509354.rc3295285055@nixpkgs.nixlore.dev>
In-Reply-To: <509354.rc3294935036@nixpkgs.nixlore.dev>
References: <509354@nixpkgs.nixlore.dev> <509354.rc3294935036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509354#discussion_r3295285055
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
> @@ -35,15 +38,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [
>      autoconf
>      automake
> +    gettext
> +    getopt
>      libtool
> +    libxml2.dev
> +    libxslt.dev

Are you sure I can drop those? There are configure checks for `libxml` and `libxslt` (for which they are added to `buildInputs`) but also separate checks for the executable `xsltproc`, `xmlcatalog` and `xmllint` which silently fail if they are not also in `nativeBuildInputs`.

The build does succeed but I'm not familiar enough with the software to know if these failed-to-finds don't cause problems later on.
