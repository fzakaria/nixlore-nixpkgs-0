From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 16:52:54 +0000
Message-ID: <494870.rc3040556994@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040556994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/helpers.nix b/nixos/modules/services/backup/kopia/helpers.nix
> @@ -0,0 +1,76 @@
> [...]
> +    PrivateTmp = true;
> +    NoNewPrivileges = true;
> +    ProtectSystem = "strict";
> +    ReadWritePaths = [
> +      "/var/lib/kopia/${name}"
> +    ]
> +    ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
> +  };

This makes it way harder to review this. Please inline.
