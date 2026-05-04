From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vsftpd: cannot log in with `localUsers` configured
Date: Mon, 04 May 2026 01:47:53 +0000
Message-ID: <515531.c4367747991@nixpkgs.nixlore.dev>
In-Reply-To: <515531@nixpkgs.nixlore.dev>
References: <515531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515531#issuecomment-4367747991
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the previous state, the `vsftpd` PAM service was not explicitly configured anywhere; it was using the defaults that are applied to all PAM services in NixOS. (Those defaults are themselves not really a documented feature, and more of an artifact of how `pam.nix` works.) That strikes me as an unsafe behavior and not something that should be restored.

Someone more familiar with `vsftpd` should fix the module. A release note sounds fine in the meantime.

I'm not sure that setting `enableVirtualUsers` is the right workaround, since the `vsftpd` PAM service will only have the `pam_userdb` rules created by the module, and nothing else. To restore the defaults as before, configure:

```nix
{
  security.pam.services.vsftpd.enable = true;
}
```
