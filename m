From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Tue, 07 Apr 2026 08:44:33 +0000
Message-ID: <503451.rc3043849368@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3043849368
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +    mkdir "$out"
> +    cp -r usr/share "$out"
> +    cp -r opt/bitwig-studio "$out"/libexec
> +
> +    # Bitwig includes a copy of libxcb-imdkit.
> +    # Removing it will force it to use our version.
> +    rm "$out"/libexec/lib/bitwig-studio/libxcb-imdkit.so.1

```suggestion
    # Bitwig includes a copy of libxcb-imdkit.
    # Removing it will force it to use our version.
    rm opt/bitwig-studio/lib/bitwig-studio/libxcb-imdkit.so.1
    mkdir "$out" && cp -r usr/share "$_"
    cp -r opt/bitwig-studio "$out"/libexec
```

Nitpick clean up.
