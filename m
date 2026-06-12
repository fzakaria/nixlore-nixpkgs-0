From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: override glew to disable EGL fixing build failure
Date: Fri, 12 Jun 2026 00:44:31 +0000
Message-ID: <530692.rc3399977681@nixpkgs.nixlore.dev>
In-Reply-To: <530692.rc3398661991@nixpkgs.nixlore.dev>
References: <530692@nixpkgs.nixlore.dev> <530692.rc3398661991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530692#discussion_r3399977681
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -117,7 +117,9 @@ stdenv.mkDerivation (finalAttrs: {
>      qtbase
>      qtmultimedia
>      openal
> -    glew
> +    # OpenSCAD's GLX offscreen renderer needs GLEW's GLXEW symbols (`__GLXEW_SGIX_pbuffer`, `__GLXEW_SGIX_fbconfig`)
> +    # which are not found in the default EGL-enabled glew and causes the build failure in https://github.com/NixOS/nixpkgs/issues/529700

Good catch, the comment was from another PR I'd just filed that had the same regression that I didn't look over thoroughly
