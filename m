From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shadow: Patch comments and tests
Date: Sun, 09 Nov 2025 18:30:34 +0000
Message-ID: <458284.rc2508240102@nixpkgs.nixlore.dev>
In-Reply-To: <458284.rc2508234267@nixpkgs.nixlore.dev>
References: <458284@nixpkgs.nixlore.dev> <458284.rc2508234267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458284#discussion_r2508240102
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
> @@ -68,10 +69,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
> +    # Don't set $PATH to /bin:/usr/bin but inherit the $PATH of the caller.
>      ./keep-path.patch
>      # Obtain XML resources from XML catalog (patch adapted from gtk-doc)
>      ./respect-xml-catalog-files-var.patch
> +    # Avoid a chown during install to fix installation with tcb enabled
> +    # Would have to be done as part of the NixOS modules,

Actually i guess the comment is not wrong, because we don't set the group, and the other patch now *only* removes the `chown`, which "would have to" happen in the module (but doesn't). So this isn't exactly wrong, i won't block on this.
