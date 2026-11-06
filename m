From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: add updateScript
Date: Fri, 06 Nov 2026 18:32:09 +0000
Message-ID: <583413.c6692393467@nixpkgs.nixlore.dev>
In-Reply-To: <583413@nixpkgs.nixlore.dev>
References: <583413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583413#issuecomment-6692393467
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are updating `kubebuilder` with `nix-update` which can update the package just fine without the update script. I personally don't have a strong opinion on this but this isn't _really_ necessary. R-ryantm can already update this package just fine, see #561931.

Note that [`nixpkgs-update`](https://github.com/NixOS/nixpkgs-update) (which is what r-ryantm is running, not to be confused with [`nix-update`](https://github.com/Mic92/nix-update) itself) has its own update logic which is used when no `passthru.updateScript` is defined. In trivial cases like this it probably doesn't matter too much, but imo it's better to be explicit. Also, without an explicit `passthru.updateScript` it's not possible to use the `maintainers/scripts/update.nix` script.
