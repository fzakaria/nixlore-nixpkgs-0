From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triangle: init at 1.6
Date: Thu, 12 Mar 2026 12:08:35 +0000
Message-ID: <497588.rc2924183954@nixpkgs.nixlore.dev>
In-Reply-To: <497588.r3936061171@nixpkgs.nixlore.dev>
References: <497588@nixpkgs.nixlore.dev> <497588.r3936061171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497588#discussion_r2924183954
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triangle/package.nix b/pkgs/by-name/tr/triangle/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    libx11
> +  ];
> +
> +  patches = lib.optionals stdenv.hostPlatform.isLinux [
> +    ./showme.c-font-patch.patch
> +  ];

```suggestion
  patches = lib.optional stdenv.hostPlatform.isLinux ./showme.c-font-patch.patch;
```
