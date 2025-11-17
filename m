From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 13:16:47 +0000
Message-ID: <462560.rc2534035785@nixpkgs.nixlore.dev>
In-Reply-To: <462560.patch.c6d27a543714@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.patch.c6d27a543714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534035785
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +  # copy currentAniBuildConfig from upstream release asset to local.properties
> +  #
> +  # CefLog.init(jcefConfig.cefSettings) is being comment out due to compile error
> +  postPatch = ''
> +    echo "jvm.toolchain.version=21" >> local.properties
> +  ''
> +  + (
> +    if (builtins.isString danDanPlayKeyId) && (builtins.isString danDanPlayKeySecret) then

```suggestion
```
Users can override postPatch themselves
