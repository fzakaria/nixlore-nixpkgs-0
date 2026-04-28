From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 28 Apr 2026 18:13:24 +0000
Message-ID: <494870.rc3156287738@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3156287738
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
> @@ -0,0 +1,535 @@
> [...]
> +            StateDirectory = "kopia/${name}";
> +            PrivateTmp = true;
> +            NoNewPrivileges = true;
> +            ProtectSystem = "strict";
> +            ReadWritePaths = [
> +              "/var/lib/kopia/${name}"
> +            ]
> +            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;

In case a user has their repo on another drive
```suggestion
            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
            RequiresMountsFor = lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
```
