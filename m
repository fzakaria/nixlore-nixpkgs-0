From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ee: init at 1.5.2
Date: Thu, 04 Sep 2025 11:14:44 +0000
Message-ID: <440047.rc2321699066@nixpkgs.nixlore.dev>
In-Reply-To: <440047.patch.d3410cf27e89@nixpkgs.nixlore.dev>
References: <440047@nixpkgs.nixlore.dev> <440047.patch.d3410cf27e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440047#discussion_r2321699066
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ee/ee/package.nix b/pkgs/by-name/ee/ee/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = "-DHAS_UNISTD=1 -DHAS_STDLIB=1 -DHAS_SYS_WAIT=1";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ee $out/bin/ee
> +  '';

its good practice to run these hooks at the start and end of the `installPhase`.
```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    cp ee $out/bin/ee
    
    runHook postInstall
  '';
```
