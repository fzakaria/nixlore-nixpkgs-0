From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Thu, 13 Nov 2025 16:41:05 +0000
Message-ID: <461163.rc2524177206@nixpkgs.nixlore.dev>
In-Reply-To: <461163.r3460674097@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.r3460674097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2524177206
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadercross/package.nix b/pkgs/by-name/sh/shadercross/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    sdl3
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "SDLSHADERCROSS_STATIC" true)
> +    (lib.cmakeBool "SDLSHADERCROSS_CLI" true)
> +    (lib.cmakeBool "SDLSHADERCROSS_DXC" true)
> +    (lib.cmakeBool "SDLSHADERCROSS_VENDORED" true)

Vendoring dependencies should be avoided when possible. Try to package it using the dependencies present in nixpkgs.
