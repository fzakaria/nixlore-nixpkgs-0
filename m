From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Fri, 17 Apr 2026 00:38:02 +0000
Message-ID: <509697.c4264402453@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-4264402453
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy So I took a shot at rewriting [`get-env.sh`](https://github.com/NixOS/nix/blob/master/src/nix/get-env.sh) in C++ as part of moving it to nixpkgs, but Sergei pointed out that this could have undesirable bootstrap complications, e.g. if someone wanted to run `nix develop` on a bootstrap derivation. What do you think? Is having it in C++ with nice json abstraction and no bash pattern matching worth the [dependencies](https://github.com/lisanna-dettwyler/nixpkgs/blob/03e63a92aac1baede2cc7c29905df720eae1eb19/pkgs/stdenv/get-env/package.nix), or should we keep the bash script? I was also going to add [`makeRcScript`](https://github.com/NixOS/nix/blob/master/src/nix/develop.cc#L348) to the program, to achieve "nix run"-able devshells produced by stdenv, but if we're sticking with bash then I think that will have to be rewritten in bash as well.

Edit: So it looks like the packages in `minimal-bootstrap` wouldn't even expose a `devShell` attribute with this patch, thus falling back to the legacy `nix develop` behavior, so maybe this isn't a big deal, but I'll wait for your input before I try to start additionally porting `makeRcScript` into this C++ program.
