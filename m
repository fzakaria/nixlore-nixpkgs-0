From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nspawn: skip root-only operations for `switch-to-configuration` in nspawn driver
Date: Mon, 22 Jun 2026 12:33:09 +0000
Message-ID: <533439.rc3452210473@nixpkgs.nixlore.dev>
In-Reply-To: <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev> <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439#discussion_r3452210473
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -165,7 +173,22 @@ let
>        chmod 0000 "$wrapperDir/${program}"
>        chown ${owner}:${group} "$wrapperDir/${program}"
>  
> -      chmod "u${if setuid then "+" else "-"}s,g${if setgid then "+" else "-"}s,${permissions}" "$wrapperDir/${program}"
> +      ${
> +        if config.boot.isNspawnContainer then
> +          # Inside a systemd-nspawn test container the build sandbox uses a user

```suggestion
          # Inside a systemd-nspawn container the build sandbox uses a user
```

See above
