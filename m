From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kani: init at 0.67.0
Date: Fri, 28 Nov 2025 23:06:29 +0000
Message-ID: <465718.rc2572640379@nixpkgs.nixlore.dev>
In-Reply-To: <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
References: <465718@nixpkgs.nixlore.dev> <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465718#discussion_r2572640379
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kani/package.nix b/pkgs/by-name/ka/kani/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    patchelf
> +  ];
> +  preFixup = ''
> +    for file in $out/bin/* ; do
> +      wrapProgram $file --set NIX_CC $NIX_CC --prefix PATH : ${lib.makeBinPath [ patchelf ]}
> +    done
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
Semi-automatic updates, so you don't need to keep track of upstream releases yourself
