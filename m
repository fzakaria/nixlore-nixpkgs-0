From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 17:02:48 +0000
Message-ID: <494870.rc3040598724@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040598724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
> @@ -0,0 +1,171 @@
> [...]
> +            };
> +        }
> +        // lib.optionalAttrs (backup.backupPrepareCommand != null) {
> +          preStart = toString (pkgs.writeScript "kopia-backup-prepare-${name}" backup.backupPrepareCommand);
> +        }
> +        // lib.optionalAttrs (backup.backupCleanupCommand != null) {
> +          postStop = toString (pkgs.writeScript "kopia-backup-cleanup-${name}" backup.backupCleanupCommand);
> +        }

script options for those exist
