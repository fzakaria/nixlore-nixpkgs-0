From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.2.1
Date: Fri, 06 Nov 2026 10:54:24 +0000
Message-ID: <481455.rc4491657195@nixpkgs.nixlore.dev>
In-Reply-To: <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
References: <481455@nixpkgs.nixlore.dev> <481455.patch.6ba2f8642bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481455#discussion_r4491657195
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +        wayland
> +        libx11
> +        libxcursor
> +        libxi
> +        libxkbcommon
> +      ]
> +    }"
> +  '';

```suggestion
    }"
    wrapProgram $gui/bin/cfait-gui \
       --prefix PATH ":" ${lib.makeBinPath [ zenity ]}
  '';
```
Quoting from [RFD](https://docs.rs/rfd/latest/rfd/).
> If you are packaging an application that uses RFD, ensure that both a supported portal backend and Zenity are installed with the package.

`zenity` is used as the fallback when a portal backend is not present.
