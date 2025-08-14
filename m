From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kylin-virtual-keyboard: init at 4.20.1.0
Date: Thu, 14 Aug 2025 07:14:11 +0000
Message-ID: <432767.rc2275693771@nixpkgs.nixlore.dev>
In-Reply-To: <432767.patch.98ebf2c4c45a@nixpkgs.nixlore.dev>
References: <432767@nixpkgs.nixlore.dev> <432767.patch.98ebf2c4c45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432767#discussion_r2275693771
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    glib-compile-schemas $out/share/glib-2.0/schemas
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/$pname \
> +      --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/$pname-$version"
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```

Add `nix-update-script`
