From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img4lib: init at 0-unstable-2021-11-28
Date: Fri, 22 Aug 2025 22:47:30 +0000
Message-ID: <435847.rc2294893625@nixpkgs.nixlore.dev>
In-Reply-To: <435847.patch.17a789092c0d@nixpkgs.nixlore.dev>
References: <435847@nixpkgs.nixlore.dev> <435847.patch.17a789092c0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435847#discussion_r2294893625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/img4lib/package.nix b/pkgs/by-name/im/img4lib/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [
> +    lzfse
> +    openssl
> +  ];
> +
> +  installPhase = "
> +    install -Dm755 img4 $out/bin/img4
> +  ";

```suggestion
  installPhase = "
    runHook preInstall

    install -Dm755 img4 $out/bin/img4
    
    runHook postInstall
  ";
```
