From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 30 Mar 2026 23:25:28 +0000
Message-ID: <500271.c4158777015@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4158777015
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dovecot-pre-start[1142]: doveconf: Fatal: Error in configuration file /etc/dovecot/dovecot.conf line 1: The first setting must be dovecot_config_version

with `services.dovecot.package = pkgs.dovecot_2_3` and if I set any only version 2.4.0 and newer are supported.

Edit: Fixed by updating the pigeonhole package attribute. Now I'm getting an ABI mismatch :thinking: 

```
dovecot-pre-start[902]: doveconf: Error: Couldn't load plugin /run/current-system/sw/lib/dovecot/modules/settings/libmanagesieve_login_settings.so: dlopen() failed: /run/current-system/sw/lib/dovecot/modules/settings/libmanagesieve_login_settings.so: undefined symbol: config_apply_line
dovecot-pre-start[902]: doveconf: Error: Couldn't load plugin /run/current-system/sw/lib/dovecot/modules/settings/libmanagesieve_settings.so: Module is for different ABI version 2.3.ABIv21(2.3.21.1) (we have 2.4.ABIv3)
dovecot-pre-start[902]: doveconf: Error: Couldn't load plugin /run/current-system/sw/lib/dovecot/modules/settings/libpigeonhole_settings.so: Module is for different ABI version 2.3.ABIv21(2.3.21.1) (we have 2.4.ABIv3)
dovecot-pre-start[902]: doveconf: Fatal: Error in configuration file /etc/dovecot/dovecot.conf line 1: The first setting must be dovecot_config_version
```

Edit: Found one remaining `dovecot` referenced leaked into `systemPackages`.
