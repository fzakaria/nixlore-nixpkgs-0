From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No driver found for AMD GPU after recent drop of amdvlk
Date: Mon, 09 Mar 2026 21:19:52 +0000
Message-ID: <498169.c4026981878@nixpkgs.nixlore.dev>
In-Reply-To: <498169@nixpkgs.nixlore.dev>
References: <498169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498169#issuecomment-4026981878
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `/run/opengl-driver/` directory doesn't exist on my machine.

That’s unexpected. Can you check again if `hardware.graphics.enable` is really set to true and that part of your config is active?
Also check for failing systemd services (`systemctl --failed`) and other suspicious things in your journal (`journalctl -b0` for the current boot).

For reference, `/run/opengl-driver/` is created here when `hardware.graphics.enable = true`: https://github.com/NixOS/nixpkgs/blob/a094f1ddbcebdde3a6b8ad9f252d7a8251efc6d2/nixos/modules/hardware/graphics.nix#L133-L134
