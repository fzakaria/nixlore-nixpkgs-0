From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwbuilder: migrate to by-name
Date: Tue, 22 Jul 2025 16:06:24 +0000
Message-ID: <427489.rc2223060785@nixpkgs.nixlore.dev>
In-Reply-To: <427489.patch.a37099dfd3a6@nixpkgs.nixlore.dev>
References: <427489@nixpkgs.nixlore.dev> <427489.patch.a37099dfd3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427489#discussion_r2223060785
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwbuilder/package.nix b/pkgs/by-name/fw/fwbuilder/package.nix
> @@ -49,8 +48,8 @@ stdenv.mkDerivation rec {
> [...]
>      '';
>      homepage = "https://github.com/fwbuilder/fwbuilder";
> -    license = licenses.gpl2Only;
> -    platforms = platforms.linux;
> -    maintainers = [ maintainers.elatov ];
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ maintainers.elatov ];

```suggestion
    maintainers = with lib.maintainers; [ elatov ];
```
