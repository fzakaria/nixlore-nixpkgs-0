From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: add mail-sender options and service
Date: Thu, 26 Nov 2026 14:04:47 +0000
Message-ID: <589462.c7194246879@nixpkgs.nixlore.dev>
In-Reply-To: <589462@nixpkgs.nixlore.dev>
References: <589462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589462#issuecomment-7194246879
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, added `mail-sender.settings`, `mail-sender.tokenFile`, and `mail-sender.mailPasswordFile`. I might have over-documented the options for `mail-sender.settings`, but it's probably fine. Most of them are required values (I think) anyways. I'm hoping that having individual files for `mail_password` and `token` will be what kanidm implements in the future so we don't have to change around the options later.

Currently both the files are loaded via `LoadCredential` and then there's a script in `ExecStartPre` that `cat`s both the secret files from systemd's `$CREDENTIALS_DIRECTORY` to environment variables, and then uses `envsubst` to edit them into the config and write the final config to the runtime directory to be used by the mail sender. Maybe a little convoluted, but it works and allows the secrets to be defined in individual files instead of relying on a `EnvironmentFile`.

Currently, you *must* set both `tokenFile` and `mailPasswordFile`, and you cannot override the temporary values set in the config for `token` and `mail_password` that are replaced by `envsubst`, I'm not sure if it would be beneficial to allow users to set `token` and `mail_password` in `mail-sender.settings`, and allow `tokenFile` and `mailPasswordFile` to be optional. Any thoughts?
