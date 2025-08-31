From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sun, 31 Aug 2025 14:27:52 +0000
Message-ID: <426687.rc2312490670@nixpkgs.nixlore.dev>
In-Reply-To: <426687.rc2312034312@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.rc2312034312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312490670
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +    environmentFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = ''
> +        The environment file to use when starting Memos.
> +
> +        ::: {.note}
> +        By default, generated from {option}`services.memos.settings`.
> +        :::

Yup, I indeed removed the defaultText and CI wasn't happy about it x) So i used your suggestion of 

```nix
defaultText = lib.literalMD ''
  generated from {option}`${opt.settings}`
'';
```
