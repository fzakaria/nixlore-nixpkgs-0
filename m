From: "gitmpr" <gitmpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Mon, 07 Dec 2026 10:30:10 +0000
Message-ID: <504370.c7479163053@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-7479163053
X-GitHub-Login: gitmpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1000101 do you use fingerprint login? On my machine (26.05, LUKS, GDM 50.3) that's how the keyring ended up with the LUKS passphrase.

`pam_gdm` in `gdm-fingerprint` passes the LUKS passphrase cached at boot to gnome-keyring as if it were the login password. If you then unlock the keyring manually, gnome-keyring re-encrypts it with the LUKS passphrase and logs `fixed login keyring password to match login password`.

To recover, unlock it with the LUKS passphrase and change the password back in Seahorse. This should stop it from happening again:

```nix
security.pam.services.gdm-fingerprint.rules.auth = {
  gdm.enable = lib.mkForce false;
  gnome_keyring.enable = lib.mkForce false;
};
```

Upstream: https://gitlab.gnome.org/GNOME/gnome-keyring/-/work_items/117
