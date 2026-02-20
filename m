From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea: After=mysql.service but mysql isn't installed and used locally
Date: Fri, 20 Feb 2026 16:45:20 +0000
Message-ID: <446408.c3935960805@nixpkgs.nixlore.dev>
In-Reply-To: <446408@nixpkgs.nixlore.dev>
References: <446408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446408#issuecomment-3935960805
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't have `mysql.service` installed on your system but reference it in `After=`, systemd will simply ignore this particular dependency. This feels to me more like a cosmetic issue than anything.

The proposed change would also break the contract in https://github.com/NixOS/nixpkgs/blob/d1e71f10ffc8585d5eefb12aa67b069b9da29b90/nixos/modules/services/misc/gitea.nix#L586-L594 and https://github.com/NixOS/nixpkgs/blob/d1e71f10ffc8585d5eefb12aa67b069b9da29b90/nixos/modules/services/misc/forgejo.nix#L505-L513

This is a question of how someone may interpret a given module option combination. And for the very few edge cases where there is a genuine technical reason why `mysql.service` should be gated behind `createDatabase` and `useMysql`, not just `useMysql`, you can always `lib.mkForce` the behavior yourself. A proper fix for this would involve removing the ambiguity, e.g. by adding yet another module option.

If folks would like to see this addressed in `nixos/forgejo`, please open a new issue to keep this issue here focused on `nixos/gitea`. 

Thanks!
