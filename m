From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mado: init at 0.3.0
Date: Sun, 31 Aug 2025 14:22:37 +0000
Message-ID: <438541.rc2312486915@nixpkgs.nixlore.dev>
In-Reply-To: <438541.r3171647819@nixpkgs.nixlore.dev>
References: <438541@nixpkgs.nixlore.dev> <438541.r3171647819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438541#discussion_r2312486915
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mado/package.nix b/pkgs/by-name/ma/mado/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out/bin"
> +    cp -v mado "$out/bin/"
> +    chmod 0755 "$out/bin/mado"

```suggestion
    install -Dm555 mado -t $out/bin
```
