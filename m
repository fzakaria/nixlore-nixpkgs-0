From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nut: fix systemd units to more closely match upstream units
Date: Wed, 10 Jun 2026 04:46:09 +0000
Message-ID: <530197.c4666616105@nixpkgs.nixlore.dev>
In-Reply-To: <530197@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197#issuecomment-4666616105
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into the source a bit to look at the reload logic. I'd recommend:

1. Setting `Type` to `notify-reload` instead of `notify`.
2. Removing the `ExecReload` command, relying on SIGHUP instead.

Both `upsd` and `upsmon` implement the `notify-reload` protocol.
