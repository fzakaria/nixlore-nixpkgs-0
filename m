From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sun, 02 Aug 2026 17:01:04 +0000
Message-ID: <547487.rc3699814948@nixpkgs.nixlore.dev>
In-Reply-To: <547487.patch.1d8eea885d71@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev> <547487.patch.1d8eea885d71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#discussion_r3699814948
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -560,6 +560,18 @@ in
>        lfs = mkIf cfg.lfs.enable {
>          PATH = cfg.lfs.contentDir;
>        };
> +
> +      # Regenerate authorized_keys & authorized_principals on startup
> +      # because the forgejo binary path (in nix store) is embedded in
> +      # both files and changes on every package update.

```suggestion
      # these files live in stateDir and embed the binary path, so
      # regenerate them when it changes
```
the third line of this comment is just explaining how nix works, and we're in nixpkgs, so it was unnecessary. the important part is just that this is mutable state outside the store
