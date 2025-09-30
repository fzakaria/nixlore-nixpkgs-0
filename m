From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-notification-http: init at 1.7.0
Date: Tue, 30 Sep 2025 22:55:23 +0000
Message-ID: <445639.rc2393010024@nixpkgs.nixlore.dev>
In-Reply-To: <445639.patch.4ec337ab0204@nixpkgs.nixlore.dev>
References: <445639@nixpkgs.nixlore.dev> <445639.patch.4ec337ab0204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445639#discussion_r2393010024
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-notification-http/package.nix b/pkgs/by-name/cr/crowdsec-notification-http/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp notification-http $out/bin/

```suggestion
    install -D --mode=0755 notification-http -t $out/bin/
```
