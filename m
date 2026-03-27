From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komorebi: fix by moving to webkitgtk_4_1
Date: Fri, 27 Mar 2026 16:36:25 +0000
Message-ID: <503484.rc3002007280@nixpkgs.nixlore.dev>
In-Reply-To: <503484.patch.358b2e106a38@nixpkgs.nixlore.dev>
References: <503484@nixpkgs.nixlore.dev> <503484.patch.358b2e106a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503484#discussion_r3002007280
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komorebi/package.nix b/pkgs/by-name/ko/komorebi/package.nix
> @@ -39,16 +39,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      clutter-gtk
>      clutter-gst
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace meson.build --replace "webkit2gtk-4.0" "webkit2gtk-4.1"
> +  '';
> +

```suggestion
  postPatch = ''
    substituteInPlace meson.build --replace-fail "webkit2gtk-4.0" "webkit2gtk-4.1"
  '';
```
