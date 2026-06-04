From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: add more context to enableWrappers description
Date: Thu, 04 Jun 2026 12:31:48 +0000
Message-ID: <527948.rc3355979321@nixpkgs.nixlore.dev>
In-Reply-To: <527948.patch.f59623d1215d@nixpkgs.nixlore.dev>
References: <527948@nixpkgs.nixlore.dev> <527948.patch.f59623d1215d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527948#discussion_r3355979321
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -181,8 +181,21 @@ in
> [...]
>    options = {
> -    security.enableWrappers = lib.mkEnableOption "SUID/SGID wrappers" // {
> +    security.enableWrappers = lib.mkEnableOption "" // {
>        default = true;
> +      description = ''
> +        Whether to enable SUID/SGID wrappers.
> +
> +        ONLY DISABLE THEM IF YOU KNOW WHAT YOU'RE DOING.

Use a warning block:
```
::: {.warning}

:::
```
