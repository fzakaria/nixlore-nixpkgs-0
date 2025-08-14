From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudflare-ddns: init at 2.0
Date: Thu, 14 Aug 2025 03:05:11 +0000
Message-ID: <433367.rc2275215874@nixpkgs.nixlore.dev>
In-Reply-To: <433367.patch.5b42f3cb95bb@nixpkgs.nixlore.dev>
References: <433367@nixpkgs.nixlore.dev> <433367.patch.5b42f3cb95bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433367#discussion_r2275215874
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    jq
> +    coreutils
> +    gawk
> +    gnugrep
> +  ];
> +
> +  dontBuild = true;
> +

```suggestion
  postPatch = ''
    substituteInPlace cloudflare-ddns.sh \
      --replace-fail '#!/bin/bash' '#!${lib.getExe bashNonInteractive}'
  '';
```

No need to modify the standard environment

Patch the sebang
