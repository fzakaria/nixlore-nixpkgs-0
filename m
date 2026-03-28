From: "mrshiposha" <mrshiposha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pam_namespace configuration
Date: Sat, 28 Mar 2026 15:38:15 +0000
Message-ID: <504392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504392
X-GitHub-Login: mrshiposha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to nixos-25.11 pam_namespace.so read the configuration file at `/etc/security/namespace.conf`.
I relied on this in my multiseat setup via `environment.etc`.

nixos-25.11 [changed](https://github.com/NixOS/nixpkgs/blob/1073dad219cb244572b74da2b20c7fe39cb3fa9e/pkgs/by-name/li/linux-pam/package.nix#L100) the `sysconfdir` option, so now the pam_namespace.so reads the `/nix/store/<...>/etc/security/namespace.conf` (as well as `/nix/store/<...>/etc/security/namespace.d/*`).

Is there a non hacky way to modify the `namespace.conf` under these circumstances?

Maybe the package itself should be fixed, so it would read the conf file from `/etc` as it did before.
(See nixos-25.05, it seems [it explicitly sets](https://github.com/NixOS/nixpkgs/blob/ac62194c3917d5f474c1a844b6fd6da2db95077d/pkgs/by-name/li/linux-pam/package.nix#L71) the sysconfdir to `/etc/security`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504392
