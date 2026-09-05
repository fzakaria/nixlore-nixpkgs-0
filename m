From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsigcxx*: add explicit version suffix to attr, enable structuredAttrs and strictDeps, move to pkgs/by-name
Date: Sat, 05 Sep 2026 11:38:24 +0000
Message-ID: <560126.rc3940476314@nixpkgs.nixlore.dev>
In-Reply-To: <560126.patch.562727f5bf95@nixpkgs.nixlore.dev>
References: <560126@nixpkgs.nixlore.dev> <560126.patch.562727f5bf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560126#discussion_r3940476314
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsigcxx_3_0/2.0.nix b/pkgs/by-name/li/libsigcxx_3_0/2.0.nix
> @@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
>    pname = "libsigc++";
>    version = "2.12.1";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
>    src = fetchurl {
>      url = "mirror://gnome/sources/libsigc++/${lib.versions.majorMinor version}/libsigc++-${version}.tar.xz";

Minor scope creep for this PR, but maybe also migrate to `finalAttrs` and use `hash` instead?
