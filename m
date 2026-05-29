From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: enable strictDeps, add versionCheckHook, add manpages
Date: Fri, 29 May 2026 20:13:51 +0000
Message-ID: <509354.rc3326696110@nixpkgs.nixlore.dev>
In-Reply-To: <509354.rc3294935036@nixpkgs.nixlore.dev>
References: <509354@nixpkgs.nixlore.dev> <509354.rc3294935036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509354#discussion_r3326696110
X-GitHub-Login: SuperSandro2000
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

The xslt and xml tools are probably in the bin or out output in libxml2 and then they needed ot be added to both. It is probably the best to than add a comment to know why they are in both.
