From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: list-generations showing wrong "Build-date" after nix store optimise
Date: Sat, 26 Sep 2026 14:07:21 +0000
Message-ID: <435555.c5846912262@nixpkgs.nixlore.dev>
In-Reply-To: <435555@nixpkgs.nixlore.dev>
References: <435555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435555#issuecomment-5846912262
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I got the issue that made using `nix-env --list-generations` not usable for this case fixed at `nix`: https://github.com/NixOS/nix/pull/16523.

I assume we will get this fixed in the next `nix` release. Once this is done and the new `nix` version becomes the default I can remove the `nix.get_generations()` and keep just `nix.get_generations_from_nix_env()` only. This should also fix this issue since we will start using the values that build-date based on what `nix-env --list-generations` returns to us.
