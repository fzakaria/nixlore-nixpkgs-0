From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nocturne: clean up dependencies for version 1.2.1
Date: Fri, 29 May 2026 20:31:31 +0000
Message-ID: <525632.rc3326772814@nixpkgs.nixlore.dev>
In-Reply-To: <525632.patch.c36dd131bfec@nixpkgs.nixlore.dev>
References: <525632@nixpkgs.nixlore.dev> <525632.patch.c36dd131bfec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525632#discussion_r3326772814
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
> @@ -85,12 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
>      )
>    '';
>  
> +  patches = [ ./disable-navidrome-setup.patch ];

```suggestion
  # avoid installing Navidrome at runtime if not available, incompatible with the nix store
  patches = [ ./disable-navidrome-setup.patch ];
```
