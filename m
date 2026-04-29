From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: systemd stage 1 does not support Yubikeys yet
Date: Wed, 29 Apr 2026 20:04:59 +0000
Message-ID: <513332.c4347139195@nixpkgs.nixlore.dev>
In-Reply-To: <513332@nixpkgs.nixlore.dev>
References: <513332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513332#issuecomment-4347139195
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@GamerBene19](https://github.com/GamerBene19) Yes, support is offered other ways. From the PR I linked earlier:
>
> > `boot.initrd.yubikeySupport` is deprecated, and it is unsupported with systemd stage 1. Support will be removed in 26.11 along with scripted stage 1. Hardware keys in systemd stage 1 are supported with `systemd-cryptsetup(8)`. To migrate, enroll a key in a LUKS slot with `systemd-cryptenroll(1)`. Usually, systemd will automatically detect the configuration at runtime, but if necessary, configure the corresponding `crypttab(5)` options with `boot.initrd.luks.devices.<name>.crypttabExtraOpts`.
> > Note: After migrating to a new LUKS slot, the old LUKS slot used for the scripted stage 1 implementation should be removed, otherwise it could interfere with falling back to a passphrase prompt in the event the hardware key fails.
> > See:
> >
> > * https://www.freedesktop.org/software/systemd/man/systemd-cryptsetup.html
> > * https://www.freedesktop.org/software/systemd/man/systemd-cryptenroll.html
> > * https://www.freedesktop.org/software/systemd/man/crypttab.html

Sorry, I have not looked at the MR in detail. Thanks for clarifying. I think this issue is solved by the MR
