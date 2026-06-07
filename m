From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: improve eval warn of removed options for using Dovecot 2.3
Date: Sun, 07 Jun 2026 23:30:56 +0000
Message-ID: <529144.c4644426642@nixpkgs.nixlore.dev>
In-Reply-To: <529144@nixpkgs.nixlore.dev>
References: <529144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529144#issuecomment-4644426642
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don’t do that with auth_mechanisms

Its default value didn't changed:
https://github.com/NixOS/nixpkgs/blob/9b696460ac78b5ccfc17c854d8c976f20456e943/nixos/modules/services/mail/dovecot.nix#L427-L431
https://github.com/NixOS/nixpkgs/blob/535f3e6942cb1cead3929c604320d3db54b542b9/nixos/modules/services/mail/dovecot.nix#L153

Dovecot's default value doesn't contain `login`:
https://doc.dovecot.org/2.4.4/core/summaries/settings.html#auth_mechanisms
https://doc.dovecot.org/2.3/settings/core/#core_setting-auth_mechanisms
as this obsoleted SASL mechanism already used by many SMTP servers: https://github.com/MoeNetwork/Tieba-Cloud-Sign/issues/295#issuecomment-3546932443 (in chinese).
