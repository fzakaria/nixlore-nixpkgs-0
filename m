From: "legacynode" <legacynode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperhdr: 21.0.0.0 -> 22.0.0.0
Date: Sun, 11 Oct 2026 08:45:42 +0000
Message-ID: <572369.rc4240927988@nixpkgs.nixlore.dev>
In-Reply-To: <572369.rc4238686618@nixpkgs.nixlore.dev>
References: <572369@nixpkgs.nixlore.dev> <572369.rc4238686618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572369#discussion_r4240927988
X-GitHub-Login: legacynode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -66,9 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeBool "USE_SYSTEM_STB_LIBS" true)
>    ];
>  
> +  postFixup = ''
> +    addDriverRunpath $out/bin/.hyperhdr-wrapped $out/lib/hyperhdr/libsmart-pipewire.so
> +  '';
> +

Replaced the manual addDriverRunpath call with autoAddDriverRunpath in nativeBuildInputs.

The hook applies /run/opengl-driver/lib to all dynamic ELF files, including libsmart-pipewire.so. I retained a small postFixup only to add the stable libglvnd path to that plugin, as it loads EGL dynamically via dlopen().
