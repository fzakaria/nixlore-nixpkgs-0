From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Wed, 18 Nov 2026 14:32:31 +0000
Message-ID: <587981.rc4615603500@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4615603500
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118143231.IUnPH9PyTCwhQ-5ctu6yLzk4Qj51ehzXjUaaiAXPoBc@z>

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  postInstall = ''
> +    for size in 32 48 64 128; do
> +      install -Dm644 "linux/icons/gg.playit.gui-$size.png" \
> +        "$out/share/icons/hicolor/''${size}x''${size}/apps/gg.playit.gui.png"
> +    done
> +  '';
> +
> +  passthru.tests = {

Maybe `passthru.updateScript = nix-update-script { };` here for the cargo deps. I'm not sure if the bot automatically fetches those by default
