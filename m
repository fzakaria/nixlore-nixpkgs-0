From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudflare-ddns: init at 2.0
Date: Thu, 14 Aug 2025 01:59:29 +0000
Message-ID: <433367.rc2275110719@nixpkgs.nixlore.dev>
In-Reply-To: <433367.patch.5b42f3cb95bb@nixpkgs.nixlore.dev>
References: <433367@nixpkgs.nixlore.dev> <433367.patch.5b42f3cb95bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433367#discussion_r2275110719
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp cloudflare-ddns.sh $out/bin/cloudflare-ddns
> +    chmod +x $out/bin/cloudflare-ddns

```suggestion
    install -D cloudflare-ddns.sh $out/bin/cloudflare-ddns
```

Cleanup
