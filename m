From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kara: 0.8.0 -> 0.8.0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 15:52:08 +0000
Message-ID: <492805.rc2836305331@nixpkgs.nixlore.dev>
In-Reply-To: <492805.patch.07b1a0c4078e@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev> <492805.patch.07b1a0c4078e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805#discussion_r2836305331
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
> @@ -7,24 +7,37 @@
> [...]
> +    kdeclarative
> +  ];
>  
> -    runHook postInstall
> -  '';
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=$out/share/plasma/plasmoids/org.dhruv8sh.kara"
> +    "-DCMAKE_BUILD_TYPE=Release"

```suggestion
```
[nit] You can drop this line. `Release` is automatically set by default, see https://nixos.org/manual/nixpkgs/unstable/#cmake-build-type.

(sorry for the three separate reviews lmao, noticed at different times)
