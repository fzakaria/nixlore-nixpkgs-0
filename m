From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmaf: 3.0.0 -> 3.2.1
Date: Wed, 25 Nov 2026 21:08:28 +0000
Message-ID: <590669.rc4700890895@nixpkgs.nixlore.dev>
In-Reply-To: <590669.patch.eeec3a89f542@nixpkgs.nixlore.dev>
References: <590669@nixpkgs.nixlore.dev> <590669.patch.eeec3a89f542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590669#discussion_r4700890895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
> @@ -33,8 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    strictDeps = true;
>  
> -  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
> -    substituteInPlace meson.build --replace-fail '_XOPEN_SOURCE=600' '_XOPEN_SOURCE=700'
> +  # Upstream didn't bump project version (v3.2.1 tag)
> +  postPatch = lib.optionalString (finalAttrs.version == "3.2.1") ''

```suggestion
  postPatch = ''
```
we want to notice when this can be removed
