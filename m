From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modular services: factor out `systemd.mainExecStart`
Date: Sun, 15 Feb 2026 13:28:28 +0000
Message-ID: <490662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490662
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in our initial [modular service](https://nixos.org/manual/nixos/stable/#modular-services) `ghostunnel`, we find a [line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gh/ghostunnel/service.nix):

https://github.com/NixOS/nixpkgs/blob/e8e61410757b5a99ad77095d7300059ba483dbb3/pkgs/by-name/gh/ghostunnel/service.nix#L219-L221

now, from what i can tell, this line would appear not particularly specific to `ghostunnel`, to the point where in fact, i would expect other modular services to use similar logic.
as such, i would expect this to be a good candidate to factor out, such that we might automate this logic for further modular services.

(to be fair, @aanderse's [`php-fpm`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/service.nix) seems to lack this. in case this was an oversight, that could perhaps make for a further argument for automation here. for what it's worth, perhaps its `finit` could benefit from something similar - i'm not so familiar with it.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490662
