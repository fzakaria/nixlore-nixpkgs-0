From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyspray: remove directories with generated content
Date: Tue, 27 Oct 2026 00:09:01 +0000
Message-ID: <579383.c6430361852@nixpkgs.nixlore.dev>
In-Reply-To: <579383@nixpkgs.nixlore.dev>
References: <579383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579383#issuecomment-6430361852
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use flyspray, but taking a quick peek...

Oof it just tries to `chmod` those dirs doesn't it https://github.com/flyspray/flyspray/blob/v1.0-rc11/setup/index.php#L164

It seems like `cache/` isn't actually used? The [cache](https://github.com/flyspray/flyspray/blob/v1.0-rc11/includes/constants.inc.php#L86) just [goes for `sys_get_temp_dir()`](https://github.com/flyspray/flyspray/blob/v1.0-rc11/includes/class.flyspray.php#L1419); so that should be fine to remove.

`attachments/` missing seems to be handled gracefully by disabling uploads:
- https://github.com/flyspray/flyspray/blob/v1.0-rc11/includes/class.flyspray.php#L116-L119
- https://github.com/flyspray/flyspray/blob/v1.0-rc11/includes/class.user.php#L153-L156

`avatars/` missing doesn't seem to have any special handling, I wouldn't be surprised if this code path started crashing at some point, though I'm not a PHP expert: https://github.com/flyspray/flyspray/blob/v1.0-rc11/includes/modify.inc.php#L1069

I'm guessing you'll symlink these somewhere in the module you write?
