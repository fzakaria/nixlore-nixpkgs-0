From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Sun, 31 Aug 2025 17:50:54 +0000
Message-ID: <437949.rc2312564694@nixpkgs.nixlore.dev>
In-Reply-To: <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev> <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#discussion_r2312564694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  #~ fontconfig
> +  #~ ]
> +  #~ }
> +  #~ '';
> +
> +  # other fix for runtime panick
> +  postFixup = ''
> +    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" \

```suggestion
  postFixup = ''
    patchelf --set-rpath "${lib.makeLibraryPath ([ fontconfig libxkbcommon ] ++ lib.optional withX11 xorg.libX11)}" \
```
