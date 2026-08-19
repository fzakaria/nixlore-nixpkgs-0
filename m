From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Wed, 19 Aug 2026 20:02:58 +0000
Message-ID: <554085.c5347341790@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5347341790
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also works with `security.pam.services.login.gnupg.enable = true`, so I think it's triggered by the `optional pam_unix.so` in the PAM configuration that is inserted for PAM modules like gnupg or GNOME keyring that use PAM_AUTHTOK.

https://github.com/NixOS/nixpkgs/blob/8c91a71d13451abc40eb9dae8910f972f979852f/nixos/modules/security/pam.nix#L1195

Edit: `security.pam.services.login.enableGnomeKeyring = lib.mkForce false` "fixes" the issue for me as I don't utilize GNOME Keyring, though this is still a bug that should be fixed; probably upstream but that's to be determined.
