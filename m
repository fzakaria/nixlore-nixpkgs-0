From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module-backed config file generation exposed beyond NixOS
Date: Fri, 18 Sep 2026 17:04:16 +0000
Message-ID: <564656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564656
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One bit of info currently stuck in NixOS space has been generation of config files.
A NixOS service might for one define an option space like [`services.postgresql.settings`](https://search.nixos.org/options?channel=unstable&query=services.postgresql.settings&type=options#show=option%253Aservices.postgresql.settings), then eventually [manifest a file](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/services/web-servers/nginx/default.nix#L1644-L1646) in NixOS's `environment.etc` based on said info.

this functionality might be of interest to systems beyond NixOS, and as such, it might be of interest to factor this out from NixOS space to somewhere in nixpkgs space, not unlike how modular services end up exposed thru `pkgs.<pkgs>.passthru`.

edit: WIP at https://github.com/NixOS/nixpkgs/compare/master...KiaraGrouwstra:nixpkgs:module-conf-gen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564656
