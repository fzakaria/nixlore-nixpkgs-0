From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: 10.3.2 -> 10.5.2
Date: Thu, 19 Nov 2026 02:12:15 +0000
Message-ID: <562813.rc4623480190@nixpkgs.nixlore.dev>
In-Reply-To: <562813.patch.276305781481@nixpkgs.nixlore.dev>
References: <562813@nixpkgs.nixlore.dev> <562813.patch.276305781481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562813#discussion_r4623480190
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -522,6 +522,8 @@
> 
>  - The `image/repart.nix` module now requires users to explicitly enable its use via `image.repart.enable`.
> 
> +- `dhcpcd` has been updated to 10.5, which hardens its control socket ([CVE-2026-56117](https://nvd.nist.gov/vuln/detail/CVE-2026-56117)). The world-accessible `/run/dhcpcd/unpriv.sock` is gone and `/run/dhcpcd/sock` is only accessible to the `dhcpcd` user, so unprivileged users can no longer query dhcpcd (e.g. `dhcpcd -U`, `dhcpcd --dumplease`). To grant a group access, set `readgroup <group>` (read-only) or `controlgroup <group>` in [](#opt-networking.dhcpcd.extraConfig) **and** add the group to `systemd.services.dhcpcd.serviceConfig.SupplementaryGroups`. Without the latter dhcpcd fails to start.

This is somewhat brittle: the current implementation of the module appends `extraConfig`, which may or may not work for a global setting like `readgroup`: for static IPv6 addresses, it [issues](https://github.com/NixOS/nixpkgs/blob/6ceae2e7d148cbc5f8e5d554a0f8595104f2286f/nixos/modules/services/networking/dhcpcd.nix#L68) `interface` entry, which renders all statements below it (including our new `extraConfig`) scoped to the interface. For `readgroup` statement, it ignores it completely then.

Ideally, we would add a new option (`readGroup`), make it always render at the top of the config file, and instruct users to use it.

---

There's also another problem - `captive-browser` module where we get DNS servers as follows:

```nix
else if config.networking.dhcpcd.enable then
    "${pkgs.dhcpcd}/bin/dhcpcd ${iface [ "-U" ]} | ${pkgs.gnugrep}/bin/fgrep domain_name_servers"
```

As I understand, this won't work unless 1) `dhcpcd` is configured for `readgroup`; and 2) the user that runs `captive-browser` is in the group. With `readGroup` option, `captive-browser` could `mkDefault` the option to initialize the group. Then the user would only need to: `users.users.xxx.extraGroups = [ "dhcpcd-read" ];`. (We would also document this in a release note so there's no confusion.)

Let me know what you think.
