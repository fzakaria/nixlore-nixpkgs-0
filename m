From: "chenxin-yan" <chenxin-yan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dhcpcd: DHCP DNS servers never reach systemd-resolved unless polkit is enabled
Date: Sat, 03 Oct 2026 21:28:40 +0000
Message-ID: <569970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569970
X-GitHub-Login: chenxin-yan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With dhcpcd (`networking.useDHCP = true`) and `services.resolved.enable = true`, DNS servers from the DHCP lease never reach systemd-resolved unless something else turns on `security.polkit.enable`.

dhcpcd runs as the unprivileged `dhcpcd` user and sets per-link DNS through resolved's D-Bus API. #370971 made that work by adding polkit rules that let `dhcpcd` call `org.freedesktop.resolve1.set-dns-servers`, `set-domains` and `revert`. But the module only appends to `security.polkit.extraConfig`; it doesn't enable polkit, which defaults to off. On a headless host where no other module enables polkit, the rules are never loaded, and every lease logs:
```
dhcpcd[…]: Failed to set DNS configuration: Access denied
```
resolved then has no link or global DNS servers. The host itself still resolves names through resolved's `FallbackDNS`, so it's easy to miss. But `/run/systemd/resolve/resolv.conf` has no `nameserver` lines, so anything that reads that file has no DNS. In my case, Docker containers couldn't resolve `api.github.com`.

### Steps to reproduce

1. Configure a host with no desktop or other polkit consumer:
   ```nix
   {
     networking.useDHCP = true;
     services.resolved.enable = true;
   }
   ```
2. `journalctl -u dhcpcd` shows `Failed to set DNS configuration: Access denied` for each lease.
3. `resolvectl dns <iface>` is empty, and `grep nameserver /run/systemd/resolve/resolv.conf` finds nothing.
4. Add `security.polkit.enable = true;` and switch. After `systemctl restart dhcpcd`, the error is gone and the link has the DHCP-provided servers.

### Expected behaviour

Enabling dhcpcd and resolved together should be enough for DHCP's DNS servers to reach resolved. Possible fixes:

- the dhcpcd module enables polkit when resolved is enabled, e.g. `security.polkit.enable = lib.mkIf config.services.resolved.enable (lib.mkDefault true);`, or
- an assertion or warning when resolved is on and polkit is off.

`networking.dhcpcd.setHostname` already documents that it needs polkit, and the `dhcpHostname` test turns it on. The DNS path has neither a note nor a test.

### System metadata

- NixOS 26.11.20260930.c9fe7d1, aarch64-linux (Raspberry Pi 5, headless)
- dhcpcd 10.3.2, systemd 261.3
- The relevant module code is unchanged on master as of 9b8845711.

### Notify maintainers

Mentioning the author of #370971: @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569970
