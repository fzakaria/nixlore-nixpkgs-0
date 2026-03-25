From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Wed, 25 Mar 2026 12:17:22 +0000
Message-ID: <502971.c4126126451@nixpkgs.nixlore.dev>
In-Reply-To: <502971@nixpkgs.nixlore.dev>
References: <502971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971#issuecomment-4126126451
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably wait for https://github.com/NixOS/nixpkgs/pull/488508 and https://github.com/NixOS/nixpkgs/pull/445146

Also, seems that `systemd-localed` does not pick up `$LANG` at boot, so it tends to default to `C.UTF-8` when (as with this PR) `/etc/locale.conf` is not present.
What this means is that `i18n.defaultLocale` and `i18n.extraLocaleSettings` are essentially ignored if `imperativeLocale = true;`
