From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation needed for migrating Grafana secret key
Date: Sat, 28 Feb 2026 18:59:28 +0000
Message-ID: <495278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495278
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [commit 8129a2d1fa58534c855665faddd4608e19e7a0bb](https://github.com/NixOS/nixpkgs/commit/8129a2d1fa58534c855665faddd4608e19e7a0bb), `services.grafana.settings.security.secret_key` is no longer hard-coded, which is good. As a casual user it would be great to also know how to migrate to this new situation. It's great that the [documentation](https://github.com/NixOS/nixpkgs/blob/3b5d687d25eff307612004481a6b7376ff120c77/nixos/modules/services/monitoring/grafana.nix#L877-L894) mentions next steps, but some more information would be really helpful:

- The original hard-coded secret key, which is now only available in old commits. I assume users will need that to re-encrypt, so rather than have to dig through the Git history it would be good to have it documented.
- How to use the [Grafana file provider](https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#file-provider), as the syntax is kinda gnarly. I assume the option will look like `secret_key = "$__file{/run/secrets/grafana/secret_key}"`?
- When and how to re-encrypt on NixOS. Should I copy the key to the host manually and re-encrypt _before_ re-deploying, or is it easier to deploy first and then re-encrypt? The upstream documentation doesn't make this clear, and doesn't mention whether it supports re-encrypting while the old key is in place, re-encrypting after the new key is in place, or both.

Ping @neobrain as the author of the commit above, and the Grafana package maintainers: @fpletz @globin @Ma27 @Frostman @ryan4yin.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495278
