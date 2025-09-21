From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/network-interfaces: installs `host` instead of `bind` causing collisions when wanting to use other parts of `bind` (e.g. `dig`)
Date: Sun, 21 Sep 2025 08:16:31 +0000
Message-ID: <444898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444898
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Adding `dig` to the config with `documentation.man.man-db.enable = true;` causes collision warnings on the `bind^man` dependency common to both `host` (`bindutils^host`) and `dig` (`bindutils^dnsutils`).

https://github.com/NixOS/nixpkgs/blob/fe3fd1e6eb912d068abe3d040a8162fc68d67691/nixos/modules/tasks/network-interfaces.nix#L1770-L1771

Ultimately if `network-interfaces.nix` just used `bind` this issue wouldn't arise in the first place because I wouldn't need to install `dig` separately.

https://github.com/NixOS/nixpkgs/blob/fe3fd1e6eb912d068abe3d040a8162fc68d67691/pkgs/by-name/bi/bind/package.nix#L172-L176

Based on the `outputsToInstall` the intention would be to have all of them available.

### Steps to reproduce

Build the following config:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
 };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test2 = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { modulesPath, pkgs, ... }:
            {
              imports = [ "${modulesPath}/profiles/minimal.nix" ];

              boot.loader.grub.enable = false;
              fileSystems."/".device = "nodev";
              nixpkgs = {
                hostPlatform = "x86_64-linux";
              };
              system.stateVersion = "25.05";

              users = {
                mutableUsers = false;
                users.test = {
                  password = "meow";
                  isNormalUser = true;
                  group = "wheel";
                  createHome = true;
                };
              };

              # custom config here
              environment.systemPackages = [ 
                pkgs.dig
              ];
              documentation.man = {
                generateCaches = true;
                man-db.enable = true;
              };
            }
          )
        ];
      };
    };
}
```

### Expected behaviour

Any of the below:
* `network-interfaces.nix` uses `pkgs.bind` directly
* The manpages were somehow deduplicated across the various outputs of `bind`
* `bind` was rearchitected to ensure the same store path regardless of `host`, `bind`, or `dig` getting used

### Screenshots

_No response_

### Relevant log output

```console
$ nixos-rebuild build --flake .#test2 -Lvv
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/tmp/tmp.x6vYzHUXV6#nixosConfigurations."test2".config.system.build.toplevel', '--print-build-logs'], kwargs={'stdout': -1}, extra_env=None
warning: The ca-derivations experimental feature is deprecated and will be removed in Lix 2.94. See https://git.lix.systems/lix-project/lix/issues/815 for more details.
warning: The dynamic-derivations experimental feature is deprecated and will be removed in Lix 2.94. See https://git.lix.systems/lix-project/lix/issues/815 for more details.
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/arpaname.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/arpaname.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/delv.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/delv.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dig.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dig.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-cds.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-cds.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-dsfromkey.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-dsfromkey.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-importkey.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-importkey.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-keyfromlabel.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-keyfromlabel.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-keygen.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-keygen.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-ksr.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-ksr.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-revoke.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-revoke.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-settime.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-settime.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-signzone.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-signzone.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnssec-verify.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnssec-verify.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/dnstap-read.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/dnstap-read.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/host.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/host.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/mdig.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/mdig.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/named-checkconf.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/named-checkconf.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/named-checkzone.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/named-checkzone.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/named-compilezone.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/named-compilezone.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/named-journalprint.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/named-journalprint.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/named-rrchecker.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/named-rrchecker.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/nsec3hash.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/nsec3hash.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/nslookup.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/nslookup.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man1/nsupdate.1.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man1/nsupdate.1.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man5/named.conf.5.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man5/named.conf.5.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man5/rndc.conf.5.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man5/rndc.conf.5.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man8/ddns-confgen.8.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man8/ddns-confgen.8.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man8/filter-a.8.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man8/filter-a.8.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man8/filter-aaaa.8.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man8/filter-aaaa.8.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man8/named.8.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man8/named.8.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man8/rndc-confgen.8.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man8/rndc-confgen.8.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man8/rndc.8.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man8/rndc.8.gz'
man-paths> pkgs.buildEnv warning: colliding subpath (ignored): `/nix/store/6b5kw24ymygjssyr0nyh2p2c1fz6r7rb-bind-9.20.13-man/share/man/man8/tsig-keygen.8.gz' and `/nix/store/yi13zrs1ksnpgyrzfwnpxph74z86s9n9-bind-9.20.13-man/share/man/man8/tsig-keygen.8.gz'
man-paths> created 4391 symlinks in user environment
debug: nixos_rebuild.process: captured output with stdout='/nix/store/70cb6n5a6n51zl1q5z8ljgzsysgn10l8-nixos-system-nixos-25.11.20250919.8eaee11\n', stderr=None
Done. The new configuration is /nix/store/70cb6n5a6n51zl1q5z8ljgzsysgn10l8-nixos-system-nixos-25.11.20250919.8eaee11
```

### Additional context

_No response_

### System metadata

x86_64-linux, nixos-unstable (8eaee110344796db060382e15d3af0a9fc396e0e)
Lix 2.93.3

### Notify maintainers

@rnhmjoj 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444898
