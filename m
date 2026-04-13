From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/: fix various tests after #500271's dovecot changes
Date: Mon, 13 Apr 2026 12:10:49 +0000
Message-ID: <509499.rc3072874649@nixpkgs.nixlore.dev>
In-Reply-To: <509499.patch.3229f309e40c@nixpkgs.nixlore.dev>
References: <509499@nixpkgs.nixlore.dev> <509499.patch.3229f309e40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509499#discussion_r3072874649
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
> @@ -75,7 +75,12 @@ in
>  
>          services.dovecot2 = {
>            enable = true;
> -          enableImap = true;
> +          settings = {
> +            dovecot_config_version = "2.4.3";
> +            dovecot_storage_version = "2.4.3";
> +            enablePAM = true;

```suggestion
            protocols.imap = true;
```

This goes under services.dovecot2 :^)
