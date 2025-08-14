From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reprepro: init at 5.4.7
Date: Thu, 14 Aug 2025 05:51:17 +0000
Message-ID: <433545.rc2275553873@nixpkgs.nixlore.dev>
In-Reply-To: <433545.patch.e102e8f63bc8@nixpkgs.nixlore.dev>
References: <433545@nixpkgs.nixlore.dev> <433545.patch.e102e8f63bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433545#discussion_r2275553873
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reprepro/package.nix b/pkgs/by-name/re/reprepro/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    homepage = "https://salsa.debian.org/debian/reprepro/";
> +    description = "Debian package repository producer";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ baloo ];
> +    platforms = platforms.all;
> +    mainProgram = "reprepro";
> +  };
> +}

```suggestion
  meta = {
    homepage = "https://salsa.debian.org/debian/reprepro/";
    description = "Debian package repository producer";
    license = lib.licenses.gpl2;
    maintainers = with lib.maintainers; [ baloo ];
    platforms = lib.platforms.all;
    mainProgram = "reprepro";
  };
})
```

Don't use `with lib;`
