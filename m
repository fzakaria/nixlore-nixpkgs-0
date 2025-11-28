From: "ChrisBr" <ChrisBr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting /etc/hosts and hostname dynamically
Date: Fri, 28 Nov 2025 11:48:41 +0000
Message-ID: <465922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465922
X-GitHub-Login: ChrisBr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using dhcp NixOS already assigns the hostname dynamically

https://github.com/NixOS/nixpkgs/blob/600ee093dacdc7f21cdd099a0a34e2e80e1d6ae7/nixos/modules/services/networking/dhcpcd.nix#L302-L306

However, there are a couple of problems

1) dhcp passes the FQDN to hostname which can be too long. This is especially true in the Cloud e.g. GCE uses `$MACHINE_NAME.$REGION.c.$PROJECT.internal` as FQDN. We can workaround this by installing a custom hostname wrapper but should NixOS truncate the hostname to only `MACHINE_NAME` by default?

2) NixOS should add an entry for the FQDN to `/etc/hosts` so `hostname -I` and `hostname -f` work correctly

Adding an entry to `/etc/hosts` seems quite cumbersome because

1) You have to make `/etc/hosts` writable with 644.
2) You cannot write to `/etc/hosts` from dhcpcd exit run hook because it runs as [dhcpcd user](https://github.com/NixOS/nixpkgs/blob/600ee093dacdc7f21cdd099a0a34e2e80e1d6ae7/nixos/modules/services/networking/dhcpcd.nix#L314-L315) and `/etc/hosts` should be owned by root and have 644 permissions. You would need to e.g. write FQDN & IP in an exit hook to a temporary location and have another service watching the location and updating /etc/hosts. Or give dhcpcd more permissions (`allowSetuid` ?).

Should NixOS write /etc/hosts automatically when dhcpcd is enabled?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465922
