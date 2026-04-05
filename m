From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: refactor sites dir interface
Date: Sun, 05 Apr 2026 13:09:51 +0000
Message-ID: <506644.rc3036846320@nixpkgs.nixlore.dev>
In-Reply-To: <506644.rc3036623272@nixpkgs.nixlore.dev>
References: <506644@nixpkgs.nixlore.dev> <506644.rc3036623272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506644#discussion_r3036846320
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

Thanks, yes I have tested this a few times and I was getting the same code smell from it that I think you're picking up on. But after testing I think it's OK. Maybe we can talk it out.

This would clobber any changes you made to the files in `/sites` in between rebuilds, so long as those files exist in the incoming package. Most git repos don't track changes to `sites/default/files`, so there's little danger in that getting ruined, but it would affect your config files. However, because of the way most Drupal sites are developed, it would seem to me that if you wanted those changes saved, you would make them in your git repo and then deploy them out to this environment where they would take effect. Or, if settings.php is your target, you would modify the extraConfig option in nix and inject some PHP at the end of that file, where it will persist into your next rebuild. That's where most changes in `/sites` would take place anyway. This makes sense if you're following a traditional Drupal development lifecycle.

I'm also working on some docs for the wiki related to this project and because of the way this tool is structured, I think it make more sense to steer people towards thinking about this as a deployment tool. Ddev or Lando or other tools would still he the preferred way of developing your app, but this service is more production minded.

Rsync does make sense, though, and I already use it higher up to migrate the sites dir out of the base package. My only concern is that if we flagged rsync to ignore newer files it would end up breaking the deployment for people who are expecting a replacement to occur. Ultimately, that would be harder to detangle than assuming they own the upstream.
