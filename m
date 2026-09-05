From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 2.4 -> 2.5.1
Date: Sat, 05 Sep 2026 22:37:16 +0000
Message-ID: <537027.rc3942275552@nixpkgs.nixlore.dev>
In-Reply-To: <537027.patch.7315bec4324e@nixpkgs.nixlore.dev>
References: <537027@nixpkgs.nixlore.dev> <537027.patch.7315bec4324e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537027#discussion_r3942275552
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shared-mime-info/package.nix b/pkgs/by-name/sh/shared-mime-info/package.nix
> @@ -24,10 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    hash = "sha256-5eyMkfSBUOD7p8woIYTgz5C/L8uQMXyr0fhL0l23VMA=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-FZFrsCYRyLSFWSOlAt+f6jUEVNy52plhEytu+0tFFvU=";
>    };
>  
> +  postPatch = ''
> +    ln -s ${xdgmime} subprojects/xdgmime
> +  '';

That was easier than I expected.

```suggestion
  # Disable fuzzing support for xdgmime: shared-mime-info doesn't use it,
  # and it requires Linux-only APIs.
  postPatch = ''
    cp -r --no-preserve=mode ${xdgmime} subprojects/xdgmime
    substituteInPlace subprojects/xdgmime/meson.build \
      --replace-fail "subdir('fuzzing')" ""
  '';
```
