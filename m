From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octobot: init at 2.1.1
Date: Fri, 03 Apr 2026 09:12:32 +0000
Message-ID: <506114.rc3032116938@nixpkgs.nixlore.dev>
In-Reply-To: <506114.rc3032057820@nixpkgs.nixlore.dev>
References: <506114@nixpkgs.nixlore.dev> <506114.rc3032057820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506114#discussion_r3032116938
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot/package.nix b/pkgs/by-name/oc/octobot/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    ls $src
> +    mkdir -p $out/bin
> +    cp $src $out/bin/${finalAttrs.pname}
> +    chmod +x $out/bin/${finalAttrs.pname}
> +  '';

> Meta-attributes are not passed to the builder of the package. Thus, a change to a meta-attribute doesn’t trigger a recompilation of the package.

https://nixos.org/manual/nixpkgs/stable/#chap-meta.

Just use:
```
install -D $src $out/bin/octobot
```
