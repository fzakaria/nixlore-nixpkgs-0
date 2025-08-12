From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tev: 1.29 -> 2.5.2
Date: Tue, 12 Aug 2025 13:20:32 +0000
Message-ID: <428032.rc2269826065@nixpkgs.nixlore.dev>
In-Reply-To: <428032.patch.f0fb6a65cf3b@nixpkgs.nixlore.dev>
References: <428032@nixpkgs.nixlore.dev> <428032.patch.f0fb6a65cf3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428032#discussion_r2269826065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tev/package.nix b/pkgs/by-name/te/tev/package.nix
> @@ -1,55 +1,78 @@
> [...]
>      fetchSubmodules = true;
> -    hash = "sha256-ke1T5nOrDoJilpfshAIAFWw/640Gm5OaxZ+ZakCevTs=";
> +    hash = "sha256-RRGE/gEWaSwvbytmtR5fLAke8QqIeuYJQzwC++Z1bgc=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux (
> +    let
> +      waylandLibPath = lib.makeLibraryPath [ wayland ];

```suggestion
      waylandLibPath = "${lib.getLib wayland}/lib";
```
otherwise we mangle a list to a string and adding something here would very likely break things
