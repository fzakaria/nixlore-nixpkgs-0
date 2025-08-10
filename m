From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Sun, 10 Aug 2025 16:32:53 +0000
Message-ID: <432559.rc2265354144@nixpkgs.nixlore.dev>
In-Reply-To: <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2265354144
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp protopedal $out/bin/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D protopedal -t $out/bin/
    runHook postInstall
  '';
```
1. using GNU `install` is more common in Nixpkgs + takes less place
2. phases must remain adjustable, so that users could extend them without overwriting and looking up what it looks like
