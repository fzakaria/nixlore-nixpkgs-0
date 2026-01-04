From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sun, 04 Jan 2026 16:14:38 +0000
Message-ID: <476455.rc2659769166@nixpkgs.nixlore.dev>
In-Reply-To: <476455.patch.add0b2ae1423@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev> <476455.patch.add0b2ae1423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#discussion_r2659769166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -22,109 +26,186 @@
> [...]
> +        "-DDOWNLOAD_CAPSTONE=off"
> +        "-DTRACY_STATIC=off"
> +        "-DCPM_LOCAL_PACKAGES_ONLY=on"
> +      ]
> +      ++ lib.optional (stdenv.hostPlatform.isLinux && withGtkFileSelector) "-DGTK_FILESELECTOR=ON"
> +      ++ lib.optional (stdenv.hostPlatform.isLinux && !withWayland) "-DLEGACY=on";
> +
> +      env.NIX_CFLAGS_COMPILE = toString ([ ] ++ lib.optional stdenv.hostPlatform.isLinux "-ltbb");

```suggestion
      env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-ltbb";
```
