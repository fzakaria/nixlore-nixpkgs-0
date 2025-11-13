From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Thu, 13 Nov 2025 21:01:29 +0000
Message-ID: <456521.c3529699062@nixpkgs.nixlore.dev>
In-Reply-To: <456521@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#issuecomment-3529699062
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently to create a user (which is what you want on a first install), you need to run `php artisan p:user:make` but that is `/nix/store/...-php /nix/store/...-pterodactyl-panel p:user:make` which would be troubling if you haven't read Pterodactyl's documentation. I'm not sure what could be done about this though? Sonmething like `pterodactyl-cli p:user:make`?

You could add something like that in the module. A `writeShellApplication` builder called `pterodactyl-create-user` or similar, and put it in `environment.systemPackages`. You'd want to put php in the runtimeInputs. Then in the `meta.longDescription` explain it's a required step to run that command after enabling the modules. There's probably a more elegant/Nix-y way to do it, but this should be fairly user friendly. Ideally, this is addressed upstream so it's not required here.
