From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Allow multiple environment files
Date: Wed, 01 Oct 2025 14:15:18 +0000
Message-ID: <446345.rc2394774874@nixpkgs.nixlore.dev>
In-Reply-To: <446345.rc2394618999@nixpkgs.nixlore.dev>
References: <446345@nixpkgs.nixlore.dev> <446345.rc2394618999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446345#discussion_r2394774874
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -172,16 +172,17 @@ in
> [...]
>        example = "/var/lib/vaultwarden.env";
>        description = ''
> -        Additional environment file as defined in {manpage}`systemd.exec(5)`.
> +        Additional environment file or files as defined in {manpage}`systemd.exec(5)`.
>  
>          Secrets like {env}`ADMIN_TOKEN` and {env}`SMTP_PASSWORD`
>          should be passed to the service without adding them to the world-readable Nix store.
> +        NB: If passing a relative path like `./env-file`, the file will be moved to the Nix store. Use [agenix](https://github.com/ryantm/agenix) or [sops-nix](https://github.com/Mic92/sops-nix) if you want to distribute secrets this way.

(Also note, that the sentence only states "relative --> store", which is true. It does not say anything about non-relative paths)
