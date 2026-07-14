From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 15:28:21 +0000
Message-ID: <535285.c4970946259@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4970946259
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patch that out to call `$out/bin/esphome-device-builder` instead.

The issue is that it tries to run `sys.executable` with `-m`, for example here: https://github.com/esphome/device-builder/blob/55ee8041656350715fb0e03c6f7355a9d8839be5/esphome_device_builder/controllers/_device_state_monitor/_api_probe.py#L130-L132
So I don't think calling the wrapped executable will work instead. But perhaps I misunderstood you?
