From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 07 Apr 2026 17:00:30 +0000
Message-ID: <494870.rc3046632100@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3040542340@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3040542340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3046632100
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/default.nix b/nixos/modules/services/backup/kopia/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +                Path to a file containing the repository password (KOPIA_PASSWORD).
> +              '';
> +              example = "/run/secrets/kopia-password";
> +            };
> +
> +            user = lib.mkOption {
> +              type = lib.types.str;
> +              default = "root";

I'm currently using root to ensure maximum compatibility, following the pattern of restic and borgbackup (see links below). Would you prefer me to switch to the kopia user instead, or does sticking with root make more sense here?

- [restic](https://search.nixos.org/options?channel=unstable&query=restic&show=services.restic.backups.%3Cname%3E.user)
- [borgbackup](https://search.nixos.org/options?channel=unstable&query=borg&show=services.borgbackup.jobs.%3Cname%3E.user)
