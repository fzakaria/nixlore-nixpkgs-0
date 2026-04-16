From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Thu, 16 Apr 2026 02:04:12 +0000
Message-ID: <502388.rc3090380118@nixpkgs.nixlore.dev>
In-Reply-To: <502388.patch.5e7cbf669671@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.patch.5e7cbf669671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3090380118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    dbus
> +    (lib.getBin bashNonInteractive)
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    cp ../script/otbr-firewall $out/bin/
> +    chmod +x $out/bin/otbr-firewall

```suggestion
    install -Dtm 555 $out/bin ../script/otbr-firewall
```
