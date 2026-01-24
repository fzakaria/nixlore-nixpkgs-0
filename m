From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Sat, 24 Jan 2026 13:05:51 +0000
Message-ID: <471304.rc2724130623@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2724130623
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +    sourceRoot = "${finalAttrs.src.name}/gephgui-wry/gephgui";
> +    npmDepsHash = "sha256-dGzmdvzKp/JHCgDf3NJb0oolgW4Y/spagzpeVpMF28w=";
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -aR dist/* $out/
> +    '';

```suggestion
    installPhase = ''
      runHook preInstall
      
      mkdir -p $out
      cp -aR dist/* $out/
      
      runHook postInstall
    '';
```
