From: "peterkmet" <peterkmet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 15 Feb 2026 12:14:46 +0000
Message-ID: <446307.c3904332353@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3904332353
X-GitHub-Login: peterkmet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on: NixOS 26.05, x86_64-linux, commit 675f491

Great work on this refactor — the module is a big improvement in clarity over the current upstream version. Engine, hub collections, acquisitions (journalctl + file), CAPI community blocklist (15k IPs pulled successfully), and the iptables firewall bouncer all work well together. Declarative hub management via hub.collections is especially nice.

Issues required manual workarounds:

CAPI registration: Setting settings.config.api.server.online_client.credentials_path is not enough on a fresh install — the credentials file doesn't exist yet and the setup service doesn't auto-register. I had to run cscli capi register --file /var/lib/crowdsec/online_api_credentials.yaml manually. Note that running cscli capi register without --file silently fails on NixOS because it tries to write to read-only /etc/crowdsec/.

Firewall bouncer: registerBouncer.enable = true fails with Failed to set up mount namespacing: /var/lib/private/crowdsec: No such file or directory due to DynamicUser timing. Had to register manually with cscli bouncers add firewall-bouncer, save the key to a file, and use secrets.apiKeyPath. Also, crowdsec-firewall-bouncer.nix:93 still references the old settings.general.api.server.listen_uri instead of settings.config.api.server.listen_uri, so settings.api_url must be set explicitly.

Caddy log permissions: CrowdSec file acquisition couldn't read Caddy logs because they default to 0600 caddy:caddy. Fixed by adding users.users.crowdsec.extraGroups = [ "caddy" ] and setting systemd.services.caddy.serviceConfig.UMask = "0027" so new logs are created as 0640 (group-readable). Existing logs need a one-time chmod 640 /var/log/caddy/*.log
