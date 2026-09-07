From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: cannot sign in
Date: Mon, 07 Sep 2026 15:04:15 +0000
Message-ID: <550217.c5572530723@nixpkgs.nixlore.dev>
In-Reply-To: <550217@nixpkgs.nixlore.dev>
References: <550217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550217#issuecomment-5572530723
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC I was `nix run`ning it. I'll try to reproduce on latest nixpkgs master. This is my firefox config, it's pretty standard so I'm confident that my firefox config isn't to blame. Might be related to the bug https://github.com/NixOS/nixpkgs/pull/494847 tracked down?

```
{
  lib,
  config,
  pkgs,
  ...
}:

lib.mkIf config.services.graphical-desktop.enable {
  extraProfiles.singleton.packages = [
    (pkgs.wrapFirefox pkgs.firefox-unwrapped {
      extraPrefs = lib.concatStringsSep "\n" (
        lib.mapAttrsToList
          (
            name: value:
            ''lockPref("${name}", ${
              if lib.isBool value then
                (if value then "true" else "false")
              else if lib.isInt value then
                toString value
              else
                ''"${value}"''
            });''
          )
          {
            # Enable theming
            "widget.gtk.libadwaita-colors.enabled" = false;

            # Switch default search engine to DDG
            "browser.search.defaultenginename" = "DuckDuckGo";
            "browser.search.defaulturl" = "https://duckduckgo.com/?q=";

            # Disable FF Password manager (I use KeePassXC)
            "signon.rememberSignons" = false;
            "signon.prefillForms" = false;
            "browser.formfill.enable" = false;

            # We're on NixOS, firefox can't update itself
            "update_notifications.enabled" = false;
          }
      );
    })
  ];
}
```
