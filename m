From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephgui-wry: init at 5.4.1
Date: Sat, 24 Jan 2026 12:57:57 +0000
Message-ID: <471304.rc2724122906@nixpkgs.nixlore.dev>
In-Reply-To: <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
References: <471304@nixpkgs.nixlore.dev> <471304.patch.bd69ab7156ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471304#discussion_r2724122906
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      startupWMClass = "geph";
> +    })
> +  ];
> +
> +  passthru = {
> +    inherit pac-cmd;
> +    inherit (finalAttrs) gephgui;
> +    updateScript = nix-update-script { };

This should also update `gephgui` when updating `gephgui-wry`:
```suggestion
    updateScript = nix-update-script {
      extraArgs = [
        "--subpackage=gephgui"
      ];
    };
```
