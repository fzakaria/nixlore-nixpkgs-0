From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sharkfin: init at 0.12.1
Date: Wed, 11 Nov 2026 18:48:30 +0000
Message-ID: <586784.rc4541958786@nixpkgs.nixlore.dev>
In-Reply-To: <586784.patch.ef2b884fd43f@nixpkgs.nixlore.dev>
References: <586784@nixpkgs.nixlore.dev> <586784.patch.ef2b884fd43f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586784#discussion_r4541958786
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkfin/package.nix b/pkgs/by-name/sh/sharkfin/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    udev
> +    webkitgtk_4_1
> +  ];
> +
> +  doInstallCheck = stdenv.hostPlatform.isLinux;

```suggestion
  doInstallCheck = true;
```
This can just be set to `true` since `meta.platforms` is set to `"x86_64-linux"` anyway.  When set to `true`, it really only runs these *when it can* (i.e. when it can execute the binaries on the build machine).
