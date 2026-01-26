From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0.0.3 -> 0.0.4
Date: Mon, 26 Jan 2026 13:56:51 +0000
Message-ID: <483422.c3799748472@nixpkgs.nixlore.dev>
In-Reply-To: <483422@nixpkgs.nixlore.dev>
References: <483422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483422#issuecomment-3799748472
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine: waiting for a window to appear
machine: must succeed: xwininfo -root -tree | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'
[...]
machine # X Error: 9: Bad Drawable
machine #   Request Major code: 14
machine #   ResourceID in failed request: 0x600051
machine #   Serial number of failed request: 44
machine # X Error: 3: Bad Window
machine #   Request Major code: 15
machine #   ResourceID in failed request: 0x600051
machine #   Serial number of failed request: 46
machine # xwininfo: error: Can't query window tree.
```

Intermittent failure of `xwininfo` during `wait_for_window`, known issue (at least to me). #402032 maybe helps, but since this is down to flakiness I haven't had the certainty to go forward with that…
