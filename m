From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: stop adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching
Date: Wed, 25 Nov 2026 20:50:33 +0000
Message-ID: <539637.c7174261538@nixpkgs.nixlore.dev>
In-Reply-To: <539637@nixpkgs.nixlore.dev>
References: <539637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539637#issuecomment-7174261538
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge conflicts resolved in https://github.com/NixOS/nixpkgs/compare/4f0fd673183b9ad2ef3b419bf2c4461c5f29d51e...5c276f068e28a87b16653886f7ddeda3aba15eb2
```sh
$ git range-diff 4f0fd673183b9ad2ef3b419bf2c4461c5f29d51e^..4f0fd673183b9ad2ef3b419bf2c4461c5f29d51e 5c276f068e28a87b16653886f7ddeda3aba15eb2^..5c276f068e28a87b16653886f7ddeda3aba15eb2
1:  4f0fd673183b ! 1:  5c276f068e28 clash-verge-rev: stop adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching
    @@ Commit message
      ## nixos/doc/manual/release-notes/rl-2611.section.md ##
     @@
      
    - - When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
    + - `services.neo4j.tls.<policy_name>`: This policy is no longer enabled by default. If you rely on this policy, you must now explicitly opt-in by setting `services.neo4j.tls.<policy_name>.enable = true;`.
      
     +- The package `clash-verge-rev` now no longer adding `x-scheme-handler/clash{,-verge}=clash-verge.desktop` to `~/.config/mimeapps.list` while launching. You may use home-manager option `xdg.mimeApps` to restore them.
     +
      - `systemd.user.extraConfig` has been removed in favor of the structured [](#opt-systemd.user.settings.Manager) option. Use `systemd.user.settings.Manager` to set any `systemd-user.conf(5)` option directly. For example, replace `systemd.user.extraConfig = "DefaultTimeoutStartSec=60";` with `systemd.user.settings.Manager.DefaultTimeoutStartSec = 60;`.
      
    - - `services.timesyncd.extraConfig` has been removed in favor of the structured [](#opt-services.timesyncd.settings.Time) option. Use `services.timesyncd.settings.Time` to set any `timesyncd.conf(5)` option directly. For example, replace `services.timesyncd.extraConfig = "PollIntervalMaxSec=180";` with `services.timesyncd.settings.Time.PollIntervalMaxSec = 180;`.
    + - `systemd.nspawn.<name>.settings` has been introduced to replace the individual `execConfig`, `filesConfig` and `networkConfig` options. A rename notice has been added so that existing configurations continue to work.
     
      ## pkgs/by-name/cl/clash-verge-rev/prevent-writing-mimeapps.patch (new) ##
     @@
```
