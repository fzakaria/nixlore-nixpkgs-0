From: "AlexeyRaga" <AlexeyRaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.semver: add other platforms
Date: Tue, 02 Dec 2025 04:32:06 +0000
Message-ID: <445233.c3600143320@nixpkgs.nixlore.dev>
In-Reply-To: <445233@nixpkgs.nixlore.dev>
References: <445233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445233#issuecomment-3600143320
X-GitHub-Login: AlexeyRaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand why tests are unhappy, the plugin builds for my (and my colleagues) MacOS with this overlay:
```nix
self: super: {
  nushellPlugins = super.nushellPlugins // {
    semver = super.nushellPlugins.semver.overrideAttrs (oldAttrs: {
      
      meta = oldAttrs.meta // {
        platforms = super.lib.platforms.linux ++ super.lib.platforms.darwin;
      };
    });
  };
}
```
