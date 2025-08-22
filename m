From: "mbleichner" <mbleichner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: list-generations showing wrong "Build-date" after nix store optimise
Date: Fri, 22 Aug 2025 05:50:55 +0000
Message-ID: <435555.c3213124243@nixpkgs.nixlore.dev>
In-Reply-To: <435555@nixpkgs.nixlore.dev>
References: <435555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435555#issuecomment-3213124243
X-GitHub-Login: mbleichner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, and I'm not saying we should use nix-env under the hood. But look at the dates. How can gen 166 have a more recent build date than 167? Clearly a bug.

I have a suspicion: when doing a `stat` on the directory of generation 166 in the nix store, I get this:
```
Modify: 1970-01-01 01:00:01.000000000 +0100
Change: 2025-08-20 20:37:39.557131251 +0200
 Birth: 2025-08-19 20:35:03.398650965 +0200
```

The `Birth` timestamp is the correct one, but `nixos-rebuild` shows the `Change` timestamp. And it looks like that one can get manipulated by `nix store optimise`:

```sh
❯ sudo nixos-rebuild list-generations
Generation  Build-date           NixOS version           Kernel          Configuration Revision  Specialisation  Current
171         2025-08-21 20:33:38  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              True
170         2025-08-21 13:56:15  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              False
169         2025-08-21 13:17:45  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              False
168         2025-08-20 20:37:08  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              False
167         2025-08-20 20:37:24  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              False
166         2025-08-20 20:37:39  25.11.20250814.fbcf476  6.16.1-cachyos  Unknown                 []              False

❯ nix store gc && nix store optimise
447 store paths deleted, 1110.71 MiB freed

❯ sudo nixos-rebuild list-generations
Generation  Build-date           NixOS version           Kernel          Configuration Revision  Specialisation  Current
171         2025-08-22 07:28:24  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              True
170         2025-08-22 07:28:50  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              False
169         2025-08-22 07:28:53  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              False
168         2025-08-20 20:37:08  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              False
167         2025-08-20 20:37:24  25.11.20250819.2007595  6.16.1-cachyos  Unknown                 []              False
166         2025-08-20 20:37:39  25.11.20250814.fbcf476  6.16.1-cachyos  Unknown                 []              False
```

Unfortunately, there's no easy way to get the birth timestamp via python. So I guess the solution would be to get the ctime from the symlink in `/nix/var/nix/profiles/` instead of the directory it is pointing at. (The symlink isn't touched by `nix store optimize`.)
