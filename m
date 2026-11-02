From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Mon, 02 Nov 2026 11:04:30 +0000
Message-ID: <524420.c6575543739@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#issuecomment-6575543739
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: webserver modularity, https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4421275256, and https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4440459943. To minimize breaking changes/renaming options, I'd like to make at least the beginnings of a plan for making the webserver system modular:

After doing some research and seeing what other modules are doing, most other php-based apps ([mediawiki](https://github.com/NixOS/nixpkgs/blob/0bb2eedc20e4739f29e8045034f2828ad7054f8f/nixos/modules/services/web-apps/mediawiki.nix#L398-L406), [wordpress](https://github.com/NixOS/nixpkgs/blob/0bb2eedc20e4739f29e8045034f2828ad7054f8f/nixos/modules/services/web-apps/wordpress.nix#L430-L446)) have options such as this:

```nix
options.services.mediawiki = {
    webserver = mkOption {
      type = types.enum [
        "apache"
        "none"
        "nginx"
      ];
      default = "apache";
      description = "Webserver to use.";
    };
};
```
[NixOS Options Search](https://search.nixos.org/options?channel=unstable&query=*.webserver&type=options)

Often they will also have options under `services.mediawiki.httpd.virtualHost` (for example) in order to configure the webserver/virtualHost section further.

So, for the pelican-panel module, I propose the following, with a couple caveats as listed below:
1. Keep `services.pelican-panel.domain` and `services.pelican-panel.port` as-is.
2. (This PR) Change `enableTraefik` to `traefik.enableProxy` (open to other name suggestions).
3. (This PR or Future) Add `services.pelican-panel.webserver`, with the options `caddy` and `none`, and adjust the caddy configuration to follow `cfg.webserver` choice.
4. (Future) Add `services.pelican-panel.caddy.enableProxy` to use caddy as the reverse proxy implementation, as well as other relevant options.
5. (Future) Add other webserver implementations (such as nginx)

Couple hangups:

First, the more I think about it, the less including traefik in this module makes sense to me. It doesn't support being a web server for php, it's a pain to integrate into the module UX/option-wise, and most other modules don't include similar configurations to set up their services with full reverse proxies/SSL and instead leave it up to the end user. But, I do like the concept of having that in a module. So:

Secondly, if we keep traefik in the module, I'm not sure how to best define it's options. My two ideas are to either have it configured under `traefik.enableProxy` (`traefik.reverseProxy`? `enableReverseProxy`? `useReverseProxy`?) or under `reverseProxy.traefik.enable`, and they both seem to have the potential to be confusing. Perhaps the former less so.

Thoughts?
