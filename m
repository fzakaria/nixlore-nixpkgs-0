From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Wed, 22 Apr 2026 11:37:41 +0000
Message-ID: <502971.c4295834037@nixpkgs.nixlore.dev>
In-Reply-To: <502971@nixpkgs.nixlore.dev>
References: <502971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971#issuecomment-4295834037
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adjusting tests

Done.

Since the static setting blocking is no longer working through a patch in systemd, the tests had to be adjusted:
- instead of verifying the contents of `/etc/vconsole.conf` and `/etc/locale.conf`, we check the output of `localectl status`, which more closely resembles real world use, as `systemd-localed` is queried directly via DBus
- It seems like there may be a bug in systemd's vconsole write handler - `systemd-localed` respects `SYSTEMD_ETC_VCONSOLE_CONF` for (some?) reads but ignores it for writes - [vconsole_write_data() in localed-util.c](https://github.com/systemd/systemd/blob/main/src/locale/localed-util.c#L322) hardcodes `/etc/vconsole.conf` as the write target, bypassing the configured path.
   Due to this, the console static config test had to be adjusted to accept runtime changes, but also expect the `VC Keymap` value to be reset on reboot, based on the declarative setting.
   Upstream PR created - https://github.com/systemd/systemd/pull/41766
