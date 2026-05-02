From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nbd: 3.25 -> 3.27.1
Date: Sat, 02 May 2026 12:36:03 +0000
Message-ID: <515240.rc3176624309@nixpkgs.nixlore.dev>
In-Reply-To: <515240.rc3176603129@nixpkgs.nixlore.dev>
References: <515240@nixpkgs.nixlore.dev> <515240.rc3176603129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515240#discussion_r3176624309
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbd/package.nix b/pkgs/by-name/nb/nbd/package.nix
> @@ -15,26 +21,45 @@
> [...]
> +    hash = "sha256-0ahoLnwLdQdpr0AuRpNoid17hXo9BWlIOWRjRwhJ/LM=";
>    };
>  
>    patches = [
> -    # fix port setting from nbdtab
> -    # https://github.com/NetworkBlockDevice/nbd/pull/154
> +    # nbd-server: drop the double-fork
> +    # https://github.com/NetworkBlockDevice/nbd/pull/184

This is a new behavior after they switch from the daemon() helper to an in-tree implementation. And the double fork breaks systemd process handling. We may be able to workaround this by setting the `-n` flag.
