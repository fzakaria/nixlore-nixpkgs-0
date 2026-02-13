From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: changedetection-io: add SockPuppetBrowser
Date: Fri, 13 Feb 2026 22:06:30 +0000
Message-ID: <490236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490236
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS service `changedetection-io` offers options to run `selenium/standalone-chrome` or `browserless/chrome` as OCI container. However, upstream prefers to use SockPuppetBrowser (https://github.com/dgtlmoon/changedetection.io/pull/2163).

**What do you think about adding an option to run `dgtlmoon/sockpuppetbrowser` as OCI container (or replacing `browserless/chrome` with it)?**

## Background

I used the NixOS `changedetection-io` service for a few days with the option `playwrightSupport = true` to use the "visual selector". Many thanks to you for creating the module!

However, some websites could not be fetched. Changedetection showed me the error "Target page, context or browser has been closed". This led me to an issue of the upstream project where they state that "we dont support browserless, please use the newer 'sockpuppetbrowser'".

I replaced the `browserless/chrome` OCI container with `dgtlmoon/sockpuppetbrowser` and the error went away :)

## Patch

If you are interested I can draft a pull request. Here is my config addition so far:

```nix
  services.changedetection-io = {
    webDriverSupport = false;
    playwrightSupport = false;
  };

  systemd.services.changedetection-io.serviceConfig.Environment = [
    "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString config.services.changedetection-io.chromePort}"
  ];

  virtualisation = {
    oci-containers.containers = {
      changedetection-io-sockpuppet = {
        image = "dgtlmoon/sockpuppetbrowser";
        environment = {
          SCREEN_WIDTH = "1920";
          SCREEN_HEIGHT = "1024";
          SCREEN_DEPTH = "16";
          MAX_CONCURRENT_CHROME_PROCESSES = "4";
        };
        ports = [
          "127.0.0.1:${toString config.services.changedetection-io.chromePort}:3000"
        ];
        extraOptions = [ "--network=bridge" ];
      };
    };
  };
```

## Maintainers

Not sure who to ping to have a look for this service module, but I assume the changedetection package maintainers are fine?
@MikaelFangel @thanegill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490236
