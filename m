From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluxbox-1.3.7: No `meta.mainProgram` set
Date: Wed, 16 Jul 2025 14:57:28 +0000
Message-ID: <425759.c3079023734@nixpkgs.nixlore.dev>
In-Reply-To: <425759@nixpkgs.nixlore.dev>
References: <425759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425759#issuecomment-3079023734
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This warning is just stating that the `mainProgram` attribute isn't set, which `lib.getExe` internally tries to use to grab the respective binary. I suspect the main reason this attribute isn't set is because there are multiple binaries provided with `pkgs.fluxbox`, and none of them qualify well-enough in the maintainer's eye as "primary". The alternative is they just forgot to add the attribute.

You can avoid the warning by using `lib.getExe' pkgs.fluxbox "fluxbox"`, which will explicitly try to find a binary named `"fluxbox"` from the `pkgs.fluxbox` derivation. This is definitely preferred for derivation with multiple binaries, so you are grabbing the one you need.
