From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 15:03:31 +0000
Message-ID: <539810.c4926509250@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#issuecomment-4926509250
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the COSMIC/greetd oo7 migration locally on NixOS 26.11 with Electron apps using `--password-store=gnome-libsecret` against oo7.

The important runtime detail is that COSMIC login goes through the `greetd` PAM service. With `pam_oo7` present but ordered before `pam_unix`, the module runs but cannot capture the login password:
```text
PAM authentication for user: can
PAM_AUTHTOK is null (password not available)
No auth token available from PAM, skipping stash
...
auto_start argument detected
No stashed password found in session
```
The Secret Service collection then remains locked after login:
```console
$ busctl --user get-property org.freedesktop.secrets /org/freedesktop/secrets/collection/Login org.freedesktop.Secret.Collection Locked
b true
```
A working local configuration required `pam_oo7` in the auth stack after `pam_unix`, and `pam_unix` could not stay `sufficient`, otherwise successful password auth short-circuits before `pam_oo7` runs.

The tested working auth/session shape for `greetd` was:
```pam
auth    required  pam_unix.so ...
auth    optional  pam_oo7.so

session required  pam_unix.so
session optional  pam_oo7.so auto_start
session optional  pam_systemd.so
```
After switching and logging in again through COSMIC/greetd, oo7 unlocked correctly and VS Code/Goofcord stopped freezing with `--password-store=gnome-libsecret`.

So I think the `security.pam.services.<name>.oo7.enable` implementation should ensure `pam_oo7` runs after the password provider has populated `PAM_AUTHTOK`, and should account for `pam_unix`’s default `sufficient` control when oo7 password capture is enabled.
