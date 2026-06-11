From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: override glew to disable EGL fixing build failure
Date: Thu, 11 Jun 2026 19:36:40 +0000
Message-ID: <530692.rc3398661991@nixpkgs.nixlore.dev>
In-Reply-To: <530692.patch.3817d2eb2408@nixpkgs.nixlore.dev>
References: <530692@nixpkgs.nixlore.dev> <530692.patch.3817d2eb2408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530692#discussion_r3398661991
X-GitHub-Login: ilian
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

```suggestion
    # RPCS3's X11 swap-interval path uses GLEW's GLXEW symbols, which
    # are not provided in the default EGL-enabled GLEW build.
```
The comment about OpenSCAD does not seem related.
