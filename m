From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 10:20:02 +0000
Message-ID: <589604.c7006279224@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7006279224
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone make a branch in their nixpkgs fork we can all contribute to so we don't need to open multiple PRs? It costs eval and build time to merge all the changes and I'd rather we try to get it all working first then submit a PR to nixpkgs.

I'm not sure if I understand, all of the other changes have been individual module improvements, and we were wanting to get simply *a* functional version of the original PR merged into nixpkgs, but I was expecting to continue on adding features/improving the modules. 

But, if we're going to use this branch to all contribute to, @Svenum, I do not have commit access to this branch.

> Isn‘t having a composer and .composer dir confusing? Shouldn‘t that be something like composer/{project,home}

What do you mean by `composer/project`? But `/var/lib/pelican/.composer` and `/var/cache/pelican/composer` both serve different purposes if that's what you mean.

> I am not too familiar on how pelican handles this, but in case Pelican reuses its composer project for the panel, wouldn‘t this mean we would manually have to install some dependencies into it? Since plugins might expect something is already installed?

I've done some digging around in the pelican source code, from what I can tell the way pelican handles composer dependencies for installing plugins is by running `composer require --update-no-dev` in the `/var/lib/pelican/www` folder, which is effectively just the upstream repo for the project (it even includes the `README.md` and `code_of_conduct.md`) and that just adds the dependencies alongside to the existing ones for pelican panel:

https://github.com/pelican/panel/blob/defe7f5cd16b4b2a193867ec6c1f28140ddb2991/app/Services/Helpers/PluginService.php#L211

So installing plugins just straight up modify the `www/` folder on disk, which poses a problem with nixos upgrades for instance since we nuke that directory and reinstall from the package on an update.

On my install (which didn't include git, unzip, or the directory configuration, but had composer and yarn-berry, which is missing here I've realized) I've had issues with installing plugins where they appear to be installed but aren't properly functional until you restart the `phpfpm-pelican` service, but restarting `pelican-setup` doesn't have the same effect, which is interesting. I still kinda suspect that one of the artisan commands in pelican-setup have something to do with it despite restarting the service not doing anything.

I intend to test the changes here out though and report back.
