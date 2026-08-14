From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Fri, 14 Aug 2026 22:20:55 +0000
Message-ID: <524420.c5298734247@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-5298734247
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, working through installing it, here's all the issues and suggestions I have with the panel so far:

---

Firstly, I was having some issues with the panel being able to access the database, and realized that the user didn't exist/wasn't being created. I dug around and realized that, as far as I can tell, `services.mysql.initialScript` *only* runs on the *first* startup of mysql, so if you've been running a mysql server for other services the user for the panel won't be created. So, this should be at the very least documented or maybe set up in some other way.

Alternatively, you can actually use socket authentication, I referenced @hythera's work on [nix-pelican](https://github.com/Hythera/nix-pelican/), (which I had been attempting to use previously, and which directed me towards this PR) and applied the [environment variables used there](https://github.com/Hythera/nix-pelican/blob/2d282ca585c51ecbbc30419ff02f21124ba32603/pelican/panel/module.nix#L28) and set up `ensureUsers` in my own config, and that seems to work fine...?

There is minimal documentation about this in pelican's docs, and this is all I really could find in the code: [1](https://github.com/pelican-dev/panel/blob/814dbadd5975d760d8d5dadbf06ca6518338ff13/config/database.php#L81), [2](https://github.com/pelican-dev/panel/blob/814dbadd5975d760d8d5dadbf06ca6518338ff13/lang/en/commands.php#L17). The latter of which says they don't recommend socket connection, though.

Another thing that would be good to incorporate is a `database.createLocally` option (as well as some other database options, username, host, etc.) which would bring it in line with some of the other services in nixpkgs. Not sure how to best set up the UX for that and letting people know to use the `secretEnvironmentFile` option though.

---

Secondly, what is the intended method of setting up the panel and adding a user? Is it to use the app installer at `<url>/installer`? If so, the `APP_INSTALLED` environment variable is [set to true](https://github.com/oskardotglobal/nixpkgs/blob/fd3785950f8438c83da4a53f41bc9dc5fac0072a/nixos/modules/services/misc/pelican-panel.nix#L31), which prevents the installer from showing up. You'd need to manually set `APP_INSTALLED` to false temporarily in the `.env` in order to use it. If so, that should be added to the documentation.

I was also running into [this known issue with beta36](https://github.com/pelican-dev/panel/pull/2496), where I got stuck looping the installer,  so I had to revert to an earlier version to run the installer, and then upgraded again.

~~I couldn't use artisan manually either as it kept giving an error about trying to find/create a logs directory in the nix store no matter how I tried to run it, despite it working fine in the systemd service.~~ Nevermind, I just found the one at `/var/lib/pelican/www/artisan`, which works fine. This should also be included in the docs, and/or maybe even used to make a [wrapper like nix-pelican does](https://github.com/Hythera/nix-pelican/blob/2d282ca585c51ecbbc30419ff02f21124ba32603/pelican/panel/module.nix#L106-L113)? e.g.:
```nix
    environment.systemPackages = [
      (pkgs.writeShellScriptBin "pelican-cli" ''
        sudo -u pelican /var/lib/pelican/www/artisan "$@"
      '')
    ];
```
In theory though, looking at [pelican's artisan docs](https://pelican.dev/docs/panel/advanced/artisan#create-a-user), it might be possible to automatically create a/the admin user through the nix options and the systemd service...? Maybe something to add later.

---

Third, it doesn't appear that I can upload files at all to the panel, like you would for plugins or eggs. It fails with the following error when trying to upload a plugin and says "Error during upload":
```
The mountedActions.0.data.file.5d3fcada-e096-4f71-9d07-9856e86b5e2f failed to upload.
```
Import from URL works fine however.

I'm not sure what's going on here, but this is my nginx configuration I'm using, if that helps:
```nix
{
  services.nginx = {
    # https://wiki.nixos.org/wiki/Nginx#Hardened_setup_with_TLS_and_HSTS_preloading
    # Use recommended settings
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;
  
    # Only allow PFS-enabled ciphers with AES256
    sslCiphers = "AES256+EECDH:AES256+EDH:!aNULL";
  };
  
  services.nginx.virtualHosts."${config.services.pelican-panel.domain}" = {
    forceSSL = true;
    enableACME = true;
    locations."/" = {
	  proxyPass = "http://localhost:${config.services.pelican-panel.port}";
	  proxyWebsockets = true;
    };
  };
}
```
---

Fourth, installing plugins via the panel that require extra composer packages (such as [generic-oidc-providers](https://hub.pelican.dev/plugins/generic-oidc-providers), source [here](https://github.com/pelican-dev/plugins/tree/main/generic-oidc-providers)) fails with the following error: `[2026-08-13 05:28:57] production.ERROR: Could not require new composer packages: sh: line 1: exec: composer: not found`, and  adding `pkgs.pelican-panel.php.packages.composer` to `environment.systemPackages` doesn't seem to fix it either. But, any plugins that don't require any extra composer packages do work in the panel.

However, installing plugins through the artisan binary I found and mentioned above does in fact work if you add the file in the panel first. This all should probably be noted in the documentation.

---

Fifth, I would like it if `secretEnvironmentFile` wasn't strictly required, or at least had an assert or warning that you need it if you don't include it in your config.

---

Sixth, if I'm in this deep you might as well add me as a second maintainer for the module lol, `lib.maintainers.nullcube`.

---

Unfortunately, I haven't even begun to work with the wings yet, but that is quite possibly enough feedback and issues for one reply so I will work on the wings and send a follow-up with that.
