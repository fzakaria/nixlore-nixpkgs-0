From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Add option to auto vacuum the Nix DB
Date: Wed, 10 Dec 2025 14:03:28 +0000
Message-ID: <435438.rc2606788615@nixpkgs.nixlore.dev>
In-Reply-To: <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
References: <435438@nixpkgs.nixlore.dev> <435438.patch.6ac37e1994aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435438#discussion_r2606788615
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
> @@ -165,6 +165,14 @@ in
>          '';
>        };
>  
> +      vacuumDB = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = ''
> +          Vacuum /nix/var/nix/db/db.sqlite before starting the Nix daemon.

```suggestion
          Run [VACUUM](https://sqlite.org/lang_vacuum.html) on the SQLite [Nix database](https://nixos.org/manual/nix/stable/glossary.html#gloss-nix-database) before starting the Nix daemon.
```
