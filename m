From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nbd: 3.25 -> 3.27.1
Date: Sat, 02 May 2026 12:13:38 +0000
Message-ID: <515240.rc3176603129@nixpkgs.nixlore.dev>
In-Reply-To: <515240.patch.be431d2db070@nixpkgs.nixlore.dev>
References: <515240@nixpkgs.nixlore.dev> <515240.patch.be431d2db070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515240#discussion_r3176603129
X-GitHub-Login: alyssais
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

Do we really want to have divergent behaviour from upstream here? I think it would be very surprising if upstream double forks and Nixpkgs' version doesn't.  In any case we should not be using fetchpatch for an unmerged PR — see pkgs/README.md.
