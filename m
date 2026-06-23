From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdup: 1.1.15 -> 1.1.16-unstable-2024-03-05
Date: Tue, 23 Jun 2026 08:20:59 +0000
Message-ID: <534126.rc3458134960@nixpkgs.nixlore.dev>
In-Reply-To: <534126.patch.3d3d66646cb2@nixpkgs.nixlore.dev>
References: <534126@nixpkgs.nixlore.dev> <534126.patch.3d3d66646cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534126#discussion_r3458134960
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdup/package.nix b/pkgs/by-name/rd/rdup/package.nix
> @@ -5,29 +5,38 @@
> [...]
> +
>    buildInputs = [
>      glib
> -    pcre
> +    pcre2
>    ];
>  
> +  installFlags = [ "INSTALL=${coreutils}/bin/install" ];

A little bit more robust.

```suggestion
  installFlags = [ "INSTALL=${lib.getExe' coreutils "install"}" ];
```
