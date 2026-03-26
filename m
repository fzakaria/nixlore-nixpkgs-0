From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Thu, 26 Mar 2026 12:41:43 +0000
Message-ID: <502971.c4134399734@nixpkgs.nixlore.dev>
In-Reply-To: <502971@nixpkgs.nixlore.dev>
References: <502971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971#issuecomment-4134399734
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, seems that `systemd-localed` does not pick up `$LANG` at boot, so it tends to default to `C.UTF-8` when (as with this PR) `/etc/locale.conf` is not present. What this means is that `i18n.defaultLocale` and `i18n.extraLocaleSettings` are essentially ignored if `imperativeLocale = true;`

Fixed - both `/etc/locale.conf` and `/etc/vconsole.conf` are created via systemd tmpfiles on the initial boot to populate the default values.
