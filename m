From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 03 Dec 2026 10:55:43 +0000
Message-ID: <589604.c7375971217@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7375971217
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some updates:

I've done some testing and I think I've found the key missing command for plugins to work properly: `pelican-artisan p:plugin:composer`, I've added it to `setupScript`. So, now, just restarting `pelican-setup.service` seems to reliably allow plugins to work properly. However, now thinking about this, I would like to maybe figure out why the panel isn't able to just do this stuff itself, since normally it can and does on other Linux systems.

Secondly, I've made some more "discoveries": The way that the panel keeps track of the plugin's installed state is by editing the plugin's `plugin.json` file to add a `meta` section. Which continues to complicate matters for nixos compatibility, but I think it's doable still:

So, with that information, here's my plan:
- Add relevant plugin options to the module (done, but am open to other option ideas/methods, e.g. changing cfg.plugins.plugins to be an attrset and have the ID be the name of the sets e.g. `plugins.plugins.generic-oidc-providers.path = ...`, which now that I think about it could very well be the better option)
- Extend pelican-setup to take the list of plugins from `cfg.plugins.plugins`, `install` them to the `${cfg.stateDir}/plugins` directory, and run `pelican-artisan p:plugin:install ID` for each of them.
- Add a warning label to the plugin page noting that imperatively installed plugins require `pelican-setup.service` to be restarted on nixos, and show the command to run to do so (need help with this)
