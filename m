From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picgo: init at 2.5.0
Date: Mon, 09 Feb 2026 05:21:10 +0000
Message-ID: <488581.rc2780655518@nixpkgs.nixlore.dev>
In-Reply-To: <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
References: <488581@nixpkgs.nixlore.dev> <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488581#discussion_r2780655518
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    const { app } = require('electron');
> +    const path = require('path');
> +
> +    // Set application name (determines config directory as ~/.config/picgo)
> +    app.setName('picgo');
> +
> +    // Load main process
> +    require(path.join(__dirname, 'dist_electron/main/index.js'));

For readability, this should go into a separate js file in the same directory as the derivation, and copied when necessary. Or, even better, this could be upstreamed.
