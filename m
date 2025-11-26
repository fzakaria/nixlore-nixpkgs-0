From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/networking: allow hostName to be an FQDN
Date: Wed, 26 Nov 2025 05:20:07 +0000
Message-ID: <465155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465155
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #94011.

As per the discussion in that issue, systemd's `hostnamectl(1)` states that FQDN hostnames should be allowed:

> The static and transient hostnames must each be either a single DNS label [..], or a sequence of such labels separated by single dots that forms a valid DNS FQDN.

The documented workaround of setting the `kernel.hostname` sysctl isn't sufficient, since that only sets the transient hostname, which can get overriden at runtime through things like DHCP.

---

The systemd wording requires either a single label or a valid FQDN, so `domain` can't be set if `hostName` is multi-part, and `fqdn` is set from `hostName` directly if it contains dots. This *should* be a non-breaking change since it only adds functionality, and `nixosTests.hostname.*` all pass with just the first or first+second commits applied. I've also gone through all ocurrences of `domain != null` and `hostName}.` and updated what made sense to use `fqdn`, which is the second commit.

Still, some current usages of `hostName` might be assuming it's only a single label. I'm not sure whether it's worth it to go through all of them or let maintainers fix them one by one if issues crop up, but either way here's an exhaustive list of the (possibly) affected files:

`git grep -rl hostName | grep -v '\\.md$' | sort`
- [ ] [`nixos/lib/testing/network.nix`](../blob/master/nixos/lib/testing/network.nix)
- [ ] [`nixos/maintainers/scripts/incus/nix.tpl`](../blob/master/nixos/maintainers/scripts/incus/nix.tpl)
- [ ] [`nixos/modules/config/networking.nix`](../blob/master/nixos/modules/config/networking.nix)
- [ ] [`nixos/modules/config/nix-remote-build.nix`](../blob/master/nixos/modules/config/nix-remote-build.nix)
- [ ] [`nixos/modules/installer/tools/tools.nix`](../blob/master/nixos/modules/installer/tools/tools.nix)
- [ ] [`nixos/modules/programs/ssh.nix`](../blob/master/nixos/modules/programs/ssh.nix)
- [ ] [`nixos/modules/security/ipa.nix`](../blob/master/nixos/modules/security/ipa.nix)
- [ ] [`nixos/modules/services/backup/bacula.nix`](../blob/master/nixos/modules/services/backup/bacula.nix)
- [ ] [`nixos/modules/services/backup/borgbackup.nix`](../blob/master/nixos/modules/services/backup/borgbackup.nix)
- [ ] [`nixos/modules/services/cluster/hadoop/default.nix`](../blob/master/nixos/modules/services/cluster/hadoop/default.nix)
- [ ] [`nixos/modules/services/cluster/kubernetes/proxy.nix`](../blob/master/nixos/modules/services/cluster/kubernetes/proxy.nix)
- [ ] [`nixos/modules/services/cluster/rancher/default.nix`](../blob/master/nixos/modules/services/cluster/rancher/default.nix)
- [ ] [`nixos/modules/services/computing/slurm/slurm.nix`](../blob/master/nixos/modules/services/computing/slurm/slurm.nix)
- [ ] [`nixos/modules/services/continuous-integration/gitea-actions-runner.nix`](../blob/master/nixos/modules/services/continuous-integration/gitea-actions-runner.nix)
- [ ] [`nixos/modules/services/continuous-integration/gitlab-runner/runner.nix`](../blob/master/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix)
- [ ] [`nixos/modules/services/databases/etcd.nix`](../blob/master/nixos/modules/services/databases/etcd.nix)
- [ ] [`nixos/modules/services/games/teeworlds.nix`](../blob/master/nixos/modules/services/games/teeworlds.nix)
- [ ] [`nixos/modules/services/home-automation/wyoming/satellite.nix`](../blob/master/nixos/modules/services/home-automation/wyoming/satellite.nix)
- [ ] [`nixos/modules/services/logging/journalwatch.nix`](../blob/master/nixos/modules/services/logging/journalwatch.nix)
- [ ] [`nixos/modules/services/mail/opendkim.nix`](../blob/master/nixos/modules/services/mail/opendkim.nix)
- [ ] [`nixos/modules/services/mail/roundcube.nix`](../blob/master/nixos/modules/services/mail/roundcube.nix)
- [ ] [`nixos/modules/services/matrix/synapse.nix`](../blob/master/nixos/modules/services/matrix/synapse.nix)
- [ ] [`nixos/modules/services/misc/dysnomia.nix`](../blob/master/nixos/modules/services/misc/dysnomia.nix)
- [ ] [`nixos/modules/services/misc/gitlab.nix`](../blob/master/nixos/modules/services/misc/gitlab.nix)
- [ ] [`nixos/modules/services/monitoring/collectd.nix`](../blob/master/nixos/modules/services/monitoring/collectd.nix)
- [ ] [`nixos/modules/services/monitoring/kapacitor.nix`](../blob/master/nixos/modules/services/monitoring/kapacitor.nix)
- [ ] [`nixos/modules/services/monitoring/munin.nix`](../blob/master/nixos/modules/services/monitoring/munin.nix)
- [ ] [`nixos/modules/services/monitoring/nagios.nix`](../blob/master/nixos/modules/services/monitoring/nagios.nix)
- [ ] [`nixos/modules/services/monitoring/prometheus/exporters/rspamd.nix`](../blob/master/nixos/modules/services/monitoring/prometheus/exporters/rspamd.nix)
- [ ] [`nixos/modules/services/network-filesystems/nfsd.nix`](../blob/master/nixos/modules/services/network-filesystems/nfsd.nix)
- [ ] [`nixos/modules/services/network-filesystems/tahoe.nix`](../blob/master/nixos/modules/services/network-filesystems/tahoe.nix)
- [ ] [`nixos/modules/services/networking/avahi-daemon.nix`](../blob/master/nixos/modules/services/networking/avahi-daemon.nix)
- [ ] [`nixos/modules/services/networking/bitlbee.nix`](../blob/master/nixos/modules/services/networking/bitlbee.nix)
- [ ] [`nixos/modules/services/networking/coturn.nix`](../blob/master/nixos/modules/services/networking/coturn.nix)
- [ ] [`nixos/modules/services/networking/dnsdist.nix`](../blob/master/nixos/modules/services/networking/dnsdist.nix)
- [ ] [`nixos/modules/services/networking/frr.nix`](../blob/master/nixos/modules/services/networking/frr.nix)
- [ ] [`nixos/modules/services/networking/jibri/default.nix`](../blob/master/nixos/modules/services/networking/jibri/default.nix)
- [ ] [`nixos/modules/services/networking/jitsi-videobridge.nix`](../blob/master/nixos/modules/services/networking/jitsi-videobridge.nix)
- [ ] [`nixos/modules/services/networking/minidlna.nix`](../blob/master/nixos/modules/services/networking/minidlna.nix)
- [ ] [`nixos/modules/services/networking/murmur.nix`](../blob/master/nixos/modules/services/networking/murmur.nix)
- [ ] [`nixos/modules/services/networking/ncdns.nix`](../blob/master/nixos/modules/services/networking/ncdns.nix)
- [ ] [`nixos/modules/services/networking/ncps.nix`](../blob/master/nixos/modules/services/networking/ncps.nix)
- [ ] [`nixos/modules/services/networking/nextcloud-spreed-signaling.nix`](../blob/master/nixos/modules/services/networking/nextcloud-spreed-signaling.nix)
- [ ] [`nixos/modules/services/networking/resilio.nix`](../blob/master/nixos/modules/services/networking/resilio.nix)
- [ ] [`nixos/modules/services/networking/smokeping.nix`](../blob/master/nixos/modules/services/networking/smokeping.nix)
- [ ] [`nixos/modules/services/networking/soju.nix`](../blob/master/nixos/modules/services/networking/soju.nix)
- [ ] [`nixos/modules/services/networking/tmate-ssh-server.nix`](../blob/master/nixos/modules/services/networking/tmate-ssh-server.nix)
- [ ] [`nixos/modules/services/networking/xandikos.nix`](../blob/master/nixos/modules/services/networking/xandikos.nix)
- [ ] [`nixos/modules/services/search/nominatim.nix`](../blob/master/nixos/modules/services/search/nominatim.nix)
- [ ] [`nixos/modules/services/security/crowdsec.nix`](../blob/master/nixos/modules/services/security/crowdsec.nix)
- [ ] [`nixos/modules/services/security/tsidp.nix`](../blob/master/nixos/modules/services/security/tsidp.nix)
- [ ] [`nixos/modules/services/system/cachix-agent/default.nix`](../blob/master/nixos/modules/services/system/cachix-agent/default.nix)
- [ ] [`nixos/modules/services/web-apps/agorakit.nix`](../blob/master/nixos/modules/services/web-apps/agorakit.nix)
- [ ] [`nixos/modules/services/web-apps/dokuwiki.nix`](../blob/master/nixos/modules/services/web-apps/dokuwiki.nix)
- [ ] [`nixos/modules/services/web-apps/drupal.nix`](../blob/master/nixos/modules/services/web-apps/drupal.nix)
- [ ] [`nixos/modules/services/web-apps/fediwall.nix`](../blob/master/nixos/modules/services/web-apps/fediwall.nix)
- [ ] [`nixos/modules/services/web-apps/fluidd.nix`](../blob/master/nixos/modules/services/web-apps/fluidd.nix)
- [ ] [`nixos/modules/services/web-apps/froide-govplan.nix`](../blob/master/nixos/modules/services/web-apps/froide-govplan.nix)
- [ ] [`nixos/modules/services/web-apps/grocy.nix`](../blob/master/nixos/modules/services/web-apps/grocy.nix)
- [ ] [`nixos/modules/services/web-apps/jirafeau.nix`](../blob/master/nixos/modules/services/web-apps/jirafeau.nix)
- [ ] [`nixos/modules/services/web-apps/jitsi-meet.nix`](../blob/master/nixos/modules/services/web-apps/jitsi-meet.nix)
- [ ] [`nixos/modules/services/web-apps/kimai.nix`](../blob/master/nixos/modules/services/web-apps/kimai.nix)
- [ ] [`nixos/modules/services/web-apps/limesurvey.nix`](../blob/master/nixos/modules/services/web-apps/limesurvey.nix)
- [ ] [`nixos/modules/services/web-apps/mainsail.nix`](../blob/master/nixos/modules/services/web-apps/mainsail.nix)
- [ ] [`nixos/modules/services/web-apps/mediawiki.nix`](../blob/master/nixos/modules/services/web-apps/mediawiki.nix)
- [ ] [`nixos/modules/services/web-apps/misskey.nix`](../blob/master/nixos/modules/services/web-apps/misskey.nix)
- [ ] [`nixos/modules/services/web-apps/moodle.nix`](../blob/master/nixos/modules/services/web-apps/moodle.nix)
- [ ] [`nixos/modules/services/web-apps/nextcloud.nix`](../blob/master/nixos/modules/services/web-apps/nextcloud.nix)
- [ ] [`nixos/modules/services/web-apps/nextcloud-notify_push.nix`](../blob/master/nixos/modules/services/web-apps/nextcloud-notify_push.nix)
- [ ] [`nixos/modules/services/web-apps/pihole-web.nix`](../blob/master/nixos/modules/services/web-apps/pihole-web.nix)
- [ ] [`nixos/modules/services/web-apps/rutorrent.nix`](../blob/master/nixos/modules/services/web-apps/rutorrent.nix)
- [ ] [`nixos/modules/services/web-apps/snipe-it.nix`](../blob/master/nixos/modules/services/web-apps/snipe-it.nix)
- [ ] [`nixos/modules/services/web-apps/sogo.nix`](../blob/master/nixos/modules/services/web-apps/sogo.nix)
- [ ] [`nixos/modules/services/web-apps/trilium.nix`](../blob/master/nixos/modules/services/web-apps/trilium.nix)
- [ ] [`nixos/modules/services/web-apps/wordpress.nix`](../blob/master/nixos/modules/services/web-apps/wordpress.nix)
- [ ] [`nixos/modules/services/web-apps/zabbix.nix`](../blob/master/nixos/modules/services/web-apps/zabbix.nix)
- [ ] [`nixos/modules/services/web-servers/apache-httpd/default.nix`](../blob/master/nixos/modules/services/web-servers/apache-httpd/default.nix)
- [ ] [`nixos/modules/services/web-servers/apache-httpd/vhost-options.nix`](../blob/master/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix)
- [ ] [`nixos/modules/services/web-servers/caddy/default.nix`](../blob/master/nixos/modules/services/web-servers/caddy/default.nix)
- [ ] [`nixos/modules/services/web-servers/caddy/vhost-options.nix`](../blob/master/nixos/modules/services/web-servers/caddy/vhost-options.nix)
- [ ] [`nixos/modules/services/web-servers/molly-brown.nix`](../blob/master/nixos/modules/services/web-servers/molly-brown.nix)
- [ ] [`nixos/modules/services/web-servers/nginx/default.nix`](../blob/master/nixos/modules/services/web-servers/nginx/default.nix)
- [ ] [`nixos/modules/services/web-servers/varnish/default.nix`](../blob/master/nixos/modules/services/web-servers/varnish/default.nix)
- [ ] [`nixos/modules/system/activation/top-level.nix`](../blob/master/nixos/modules/system/activation/top-level.nix)
- [ ] [`nixos/modules/system/boot/systemd/initrd.nix`](../blob/master/nixos/modules/system/boot/systemd/initrd.nix)
- [ ] [`nixos/modules/tasks/filesystems/nfs.nix`](../blob/master/nixos/modules/tasks/filesystems/nfs.nix)
- [ ] [`nixos/modules/tasks/network-interfaces.nix`](../blob/master/nixos/modules/tasks/network-interfaces.nix)
- [ ] [`nixos/modules/virtualisation/amazon-image.nix`](../blob/master/nixos/modules/virtualisation/amazon-image.nix)
- [ ] [`nixos/modules/virtualisation/azure-common.nix`](../blob/master/nixos/modules/virtualisation/azure-common.nix)
- [ ] [`nixos/modules/virtualisation/digital-ocean-config.nix`](../blob/master/nixos/modules/virtualisation/digital-ocean-config.nix)
- [ ] [`nixos/modules/virtualisation/ec2-data.nix`](../blob/master/nixos/modules/virtualisation/ec2-data.nix)
- [ ] [`nixos/modules/virtualisation/google-compute-config.nix`](../blob/master/nixos/modules/virtualisation/google-compute-config.nix)
- [ ] [`nixos/modules/virtualisation/lxc-image-metadata.nix`](../blob/master/nixos/modules/virtualisation/lxc-image-metadata.nix)
- [ ] [`nixos/modules/virtualisation/nixos-containers.nix`](../blob/master/nixos/modules/virtualisation/nixos-containers.nix)
- [ ] [`nixos/modules/virtualisation/openstack-config.nix`](../blob/master/nixos/modules/virtualisation/openstack-config.nix)
- [ ] [`nixos/modules/virtualisation/proxmox-image.nix`](../blob/master/nixos/modules/virtualisation/proxmox-image.nix)
- [ ] [`nixos/modules/virtualisation/proxmox-lxc.nix`](../blob/master/nixos/modules/virtualisation/proxmox-lxc.nix)
- [ ] [`nixos/tests/acme/dns01.nix`](../blob/master/nixos/tests/acme/dns01.nix)
- [ ] [`nixos/tests/amazon-init-shell.nix`](../blob/master/nixos/tests/amazon-init-shell.nix)
- [ ] [`nixos/tests/cloud-init-hostname.nix`](../blob/master/nixos/tests/cloud-init-hostname.nix)
- [ ] [`nixos/tests/cloud-init.nix`](../blob/master/nixos/tests/cloud-init.nix)
- [ ] [`nixos/tests/common/acme/server/default.nix`](../blob/master/nixos/tests/common/acme/server/default.nix)
- [ ] [`nixos/tests/dokuwiki.nix`](../blob/master/nixos/tests/dokuwiki.nix)
- [ ] [`nixos/tests/ec2.nix`](../blob/master/nixos/tests/ec2.nix)
- [ ] [`nixos/tests/grocy.nix`](../blob/master/nixos/tests/grocy.nix)
- [ ] [`nixos/tests/hostname.nix`](../blob/master/nixos/tests/hostname.nix)
- [ ] [`nixos/tests/installer.nix`](../blob/master/nixos/tests/installer.nix)
- [ ] [`nixos/tests/jibri.nix`](../blob/master/nixos/tests/jibri.nix)
- [ ] [`nixos/tests/jitsi-meet.nix`](../blob/master/nixos/tests/jitsi-meet.nix)
- [ ] [`nixos/tests/limesurvey.nix`](../blob/master/nixos/tests/limesurvey.nix)
- [ ] [`nixos/tests/mediawiki.nix`](../blob/master/nixos/tests/mediawiki.nix)
- [ ] [`nixos/tests/molly-brown.nix`](../blob/master/nixos/tests/molly-brown.nix)
- [ ] [`nixos/tests/moodle.nix`](../blob/master/nixos/tests/moodle.nix)
- [ ] [`nixos/tests/munin.nix`](../blob/master/nixos/tests/munin.nix)
- [ ] [`nixos/tests/mysql/mysql-replication.nix`](../blob/master/nixos/tests/mysql/mysql-replication.nix)
- [ ] [`nixos/tests/ncps.nix`](../blob/master/nixos/tests/ncps.nix)
- [ ] [`nixos/tests/networking/networkd-and-scripted.nix`](../blob/master/nixos/tests/networking/networkd-and-scripted.nix)
- [ ] [`nixos/tests/nextcloud/default.nix`](../blob/master/nixos/tests/nextcloud/default.nix)
- [ ] [`nixos/tests/nfs/kerberos.nix`](../blob/master/nixos/tests/nfs/kerberos.nix)
- [ ] [`nixos/tests/nixos-rebuild-target-host.nix`](../blob/master/nixos/tests/nixos-rebuild-target-host.nix)
- [ ] [`nixos/tests/nominatim.nix`](../blob/master/nixos/tests/nominatim.nix)
- [ ] [`nixos/tests/pangolin.nix`](../blob/master/nixos/tests/pangolin.nix)
- [ ] [`nixos/tests/proxy.nix`](../blob/master/nixos/tests/proxy.nix)
- [ ] [`nixos/tests/radicle.nix`](../blob/master/nixos/tests/radicle.nix)
- [ ] [`nixos/tests/roundcube.nix`](../blob/master/nixos/tests/roundcube.nix)
- [ ] [`nixos/tests/soju.nix`](../blob/master/nixos/tests/soju.nix)
- [ ] [`nixos/tests/stunnel.nix`](../blob/master/nixos/tests/stunnel.nix)
- [ ] [`nixos/tests/tayga.nix`](../blob/master/nixos/tests/tayga.nix)
- [ ] [`nixos/tests/trilium-server.nix`](../blob/master/nixos/tests/trilium-server.nix)
- [ ] [`nixos/tests/varnish.nix`](../blob/master/nixos/tests/varnish.nix)
- [ ] [`nixos/tests/vm-variant.nix`](../blob/master/nixos/tests/vm-variant.nix)
- [ ] [`nixos/tests/web-apps/agorakit.nix`](../blob/master/nixos/tests/web-apps/agorakit.nix)
- [ ] [`nixos/tests/web-apps/snipe-it.nix`](../blob/master/nixos/tests/web-apps/snipe-it.nix)
- [ ] [`nixos/tests/zrepl.nix`](../blob/master/nixos/tests/zrepl.nix)
- [ ] [`pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py`](../blob/master/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py)
- [ ] [`pkgs/by-name/ni/nixos-container/nixos-container.pl`](../blob/master/pkgs/by-name/ni/nixos-container/nixos-container.pl)
- [ ] [`pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix`](../blob/master/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix)
- [ ] [`pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix`](../blob/master/pkgs/servers/home-assistant/custom-components/xiaomi_home/package.nix)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465155
base-commit: 3ef0ac930777daf9d637d0cb564d38cf331c05ea
