From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Fri, 20 Nov 2026 10:09:41 +0000
Message-ID: <590580.rc4641146547@nixpkgs.nixlore.dev>
In-Reply-To: <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4641146547
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -937,6 +938,15 @@ assertNoAdditions {
>      ];
>    };
>  
> +  codediff-nvim = super.codediff-nvim.overrideAttrs (old: {
> +    passthru = old.passthru // {
> +      initLua = ''
> +        vim.env.CODEDIFF_WATCHER_NO_AUTO_INSTALL = 1
> +        vim.env.CODEDIFF_WATCHER_PATH = "${lib.getBin codediff}/bin/codediff-watcher"

```suggestion
        vim.env.CODEDIFF_WATCHER_PATH = "${lib.getExe' codediff "codediff-watcher"}"
```
