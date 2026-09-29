From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 29 Sep 2026 11:34:43 +0000
Message-ID: <494870.rc4132919621@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r4132919621
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
> @@ -0,0 +1,259 @@
> [...]
> +                    of the kopia source identifier (`user@host:/path`) is
> +                    derived from this by default; override independently with
> +                    {option}`source.user`.
> +                  '';
> +                };
> +
> +                source = {
> +                  user = lib.mkOption {

(starting this as a thread in here, to keep things organized)

Regarding the user model: I do think allowing this has value in its current form. A personal use-case for me for example would be:
- snapshot /home, /path/to/my/hdd, ... via my regular user account
- snapshot /var/lib as root
In general, you could reasonably give other accounts access to the config via groups or FACLs I believe.

Though a different potential problem may be whether they could clobber eachothers cache with more restrictive permissions as set by whatever kopia creates with by default.

Also, given how long this PR has been open already, I think this can reasonably be kept as a non-blocking issue and addressed in a follow-up, IMO
