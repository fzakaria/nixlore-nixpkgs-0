From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulse-visualizer: init at 1.2.2
Date: Mon, 11 Aug 2025 10:05:56 +0000
Message-ID: <432723.rc2266226075@nixpkgs.nixlore.dev>
In-Reply-To: <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
References: <432723@nixpkgs.nixlore.dev> <432723.patch.b7b779cba5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432723#discussion_r2266226075
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulse-visualizer/package.nix b/pkgs/by-name/pu/pulse-visualizer/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-warn " -march=native" "" \
> +      --replace-warn " -mtune=native" "" \
> +      --replace-warn "-Wl,-s" "" \
> +      --replace-warn " -s" "" \
> +      --replace-warn 'set(CMAKE_INSTALL_PREFIX "/usr" CACHE PATH "Installation prefix" FORCE)' ""

```suggestion
      --replace-fail " -march=native" "" \
      --replace-fail " -mtune=native" "" \
      --replace-fail "-Wl,-s" "" \
      --replace-fail " -s" "" \
      --replace-fail 'set(CMAKE_INSTALL_PREFIX "/usr" CACHE PATH "Installation prefix" FORCE)' ""
```

`--replace-fail` is more robust use here.
