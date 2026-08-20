From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Chaptarr nixos module init
Date: Thu, 20 Aug 2026 18:22:31 +0000
Message-ID: <554773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554773
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it for some days, seems to work.

The package still hasn't a wiki available: https://wiki.chaptarr.com/ should be here soon enough.
The package will be in nixpkgs after #550891
If you want audiobook conversion you are also interested in this pr getting merged: #550892 it's for m4b-tool which you can add with the `extraPackages` option.

I'm pinging the servarr maintainers: @Stunkymonkey @haylinmoore @rhoriguchi
found with `git log --format='%ae' -- nixos/modules/services/misc/servarr/ | sort -u | parallel "grep {} maintainers/maintainer-list.nix" --after-context 1 | grep "github ="`

---

You can use the following nixos vm to try chaptarr:
```nix
# nix-build '<nixpkgs/nixos>' -A vm -I nixpkgs=$(pwd) -I nixos-config=$(pwd)/test-chaptarr.nix && QEMU_NET_OPTS="hostfwd=tcp::8789-:8789" ./result/bin/run-nixos-vm -nographic
{ pkgs, ... }:
{
  imports = [
    ./nixos/modules/services/misc/servarr/chaptarr.nix
  ];

  boot.loader.grub.enable = true;
  fileSystems."/" = {
    device = "/dev/vda";
    fsType = "ext4";
  };
  users.users.root.initialPassword = "test";
  system.stateVersion = "26.11";
  documentation.man.enable = false;
  environment.systemPackages = with pkgs; [
    tcpdump
    tmux
    screen
    sqlit-tui
    tree
    inotify-tools
  ];

  services.chaptarr = {
    enable = true;
    openFirewall = true;
    extraReadWritePaths = [
      "/data/media"
    ];
    settings = {
      # postgres.host = "localhost";
      # postgres.user = "chaptarr";
      # server = {
      #   bindAddress = "*";
      #   port = 1234;
      #   sslPort = 1234;
      #   enableSsl = true;
      #   launchBrowser = false;
      #   apiKey = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
      #   authenticationMethod = "None";
      #   authenticationRequired = "Disabled";
      #   authCookieStamp = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
      #   oidcAuthority = "cccc";
      #   oidcClientId = "cccc";
      #   oidcClientSecret = "dddd";
      #   oidcScopes = "openid profile something";
      #   oidcAllowedEmails = "asdfasdf@asf.com";
      #   oidcAllowedEmailDomains = "asdfasdfsd";
      #   oidcRequireEmailVerified = false;
      #   oidcAllowAnyVerifiedUser = true;
      #   plexAuthUserId = "asdfasdfasklfdjask";
      #   plexAuthUsername = "asfdasdf";
      #   branch = "develop";
      #   logLevel = "trace";
      #   sslCertPath = "/hello";
      #   sslCertPassword = "asdfa";
      #   urlBase = "/";
      #   instanceName = "Chaptarring";
      #   installationId = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
      # };
    };
  };

  services.transmission.enable = true;
  services.transmission.package = pkgs.transmission_4;
  services.transmission.openFirewall = true;
  services.transmission.openRPCPort = true;
  services.transmission.settings.download-dir = "/data/media/downloads";
  systemd.services.transmission = {
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
  };

  systemd.tmpfiles.settings."10-test-media" = {
    "/data/media".d = {
      user = "chaptarr";
      group = "chaptarr";
      mode = "0755";
    };
  };
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554773
base-commit: 910affa55b97b4a88a4e32f6159a8b4adcc3365b
