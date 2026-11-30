From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: fix restoring system clock from RTC
Date: Mon, 30 Nov 2026 06:13:09 +0000
Message-ID: <586701.c7270423510@nixpkgs.nixlore.dev>
In-Reply-To: <586701@nixpkgs.nixlore.dev>
References: <586701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586701#issuecomment-7270423510
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested in a VM with enableRTCTrimming on and off.

In general seems fine. One question about `-r` with `dumpdir ${stateDir}`. `chrony` recommends putting the dumpdir under `/run`, not `/var` unless the machine has an interemittent connection. If it's kept in `/var`, `chronyd` will pick up the time it stored before the last shutdown. In general this shouldn't be a problem, however, on boxes such as routers which serve NTP to others this behaviour might be problematic. Was persisting across reboots intended? If not, then we should follow upstream recommendation here, I think.
