From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stalwart-mail: rename to stalwart; nixos/stalwart-mail: move to stalwart
Date: Fri, 23 Jan 2026 03:10:35 +0000
Message-ID: <481815.rc2719419333@nixpkgs.nixlore.dev>
In-Reply-To: <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev> <481815.patch.12c3b561df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2719419333
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
> @@ -190,12 +216,12 @@ in
> [...]
> +          CacheDirectory = if useLegacyDefault then "stalwart-mail" else "stalwart";
> +          StateDirectory = if useLegacyDefault then "stalwart-mail" else "stalwart";
>  
>            # Upstream uses "stalwart" as the username since 0.12.0
> -          User = "stalwart-mail";
> -          Group = "stalwart-mail";
> +          User = "${cfg.user}";
> +          Group = "${cfg.group}";

```suggestion
          User = cfg.user;
          Group = cfg.group;
```
