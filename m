From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap: lldap 0.6.1 -> 0.6.2
Date: Tue, 19 Aug 2025 17:44:02 +0000
Message-ID: <425918.rc2285923946@nixpkgs.nixlore.dev>
In-Reply-To: <425918.patch.0dfbbb561c72@nixpkgs.nixlore.dev>
References: <425918@nixpkgs.nixlore.dev> <425918.patch.0dfbbb561c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425918#discussion_r2285923946
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -102,12 +101,107 @@ in
> [...]
> +        This can lead to the admin password to drift from the one given declaratively.
> +        If that is okay for you and you want to silence the warning, set this option to `true`.
> +      '';
>      };
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [

Usually, I'd be sceptical, but since [you already mentioned that lldap started throwing](https://github.com/NixOS/nixpkgs/pull/425912#issuecomment-3106937368), this makes sense.
