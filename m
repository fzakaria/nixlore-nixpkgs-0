From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: refactor sites dir interface
Date: Sun, 05 Apr 2026 16:48:59 +0000
Message-ID: <506644.rc3037085463@nixpkgs.nixlore.dev>
In-Reply-To: <506644.rc3036623272@nixpkgs.nixlore.dev>
References: <506644@nixpkgs.nixlore.dev> <506644.rc3036623272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506644#discussion_r3037085463
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -385,27 +468,36 @@ in
> [...]
>                  set -e
>  
> -                if [ ! -d "${cfg.stateDir}/sites" ]; then
> -                  echo "Preparing sites directory..."
> -                  cp -r "${cfg.package}/share/php/${cfg.package.pname}/sites" "${cfg.stateDir}"
> -                fi
> +                echo "Updating the sites directory for ${hostName}..."
> +                cp -a -u "${sites hostName cfg}/sites/." "${cfg.stateDir}/sites/"

@drupol 

Ok, I've updated this somewhat. I pulled the `writeShellScript` out of the systemd service definition, changed it to a function that generates a `pkgs.shellScriptApplication` derivation (so we can add runtime inputs), and re-wrote the script to run rsync.

Rsync uses the archive flag to copy everything down from the sites derivation, the update flag to preserve alterations to settings.php after install (so the first install works between reboots), and it uses the `--delete` flag to remove anything from the target directory that doesn't exist in the source. It also explicitly ignores nested `files` directories because that would break stuff. It's should now be a true file replacement instead of merely an update of existing files.

I've tested this using a custom Drupal package that installs a ton of files at install time, and rebooted the machine a few times to make sure the files dir wasn't touched after the service ran. It looked good. and the other scaffolding and config files were updated/cleaned up as needed.

I'll need to make note of this behavior in the wiki so folks know what to expect, but I think that's taken care of most edge cases that could crop up. Using `git add --force` will probably be the escape hatch for getting certain weird things into the sites dir if admins run into trouble.
