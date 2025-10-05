From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic-greeter: Flashing underscore, fails to load login screen after recent update
Date: Sun, 05 Oct 2025 05:25:12 +0000
Message-ID: <448617.c3368765401@nixpkgs.nixlore.dev>
In-Reply-To: <448617@nixpkgs.nixlore.dev>
References: <448617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448617#issuecomment-3368765401
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than maintaining a fork, I recommend the following snippet:
```nix
services.greetd.settings.default_session.command = lib.mkForce ''${lib.getExe' pkgs.coreutils "env"} XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe config.services.displayManager.cosmic-greeter.package}'';
```

I'm in the middle of diwali cleaning but will look into why the new startup bin/script is failing, soon.
