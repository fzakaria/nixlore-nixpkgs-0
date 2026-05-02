From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vsftpd: cannot log in with `localUsers` configured
Date: Sat, 02 May 2026 23:29:42 +0000
Message-ID: <515531.c4364946130@nixpkgs.nixlore.dev>
In-Reply-To: <515531@nixpkgs.nixlore.dev>
References: <515531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515531#issuecomment-4364946130
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening because https://github.com/NixOS/nixpkgs/pull/420889 fixed a bug where the `vsftpd` PAM service was being created with a set of default rules when it was supposed to be disabled entirely.

The `services.vsftpd` module only tries to create the `vsftpd` PAM service when `cfg.enableVirtualUsers && cfg.userDbPath != null`, which is false in your config because those options are not set. You need to configure these if you want to use `pam_userdb`. (That's not new - it's how `services.vsftpd` is intended to work.)

But because of the bug, the older nixpkgs commit results in a default `vsftpd` PAM service with the wrong rules. The fix results in the `vsftpd` PAM service going away in your example config.

If you want to use a `vsftpd` PAM service but without using `services.vsftpd.enableVirtualUsers`, then you need to configure `security.pam.services.vsftpd` yourself.
