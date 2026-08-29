From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: need supported way to disable self-updates
Date: Sat, 29 Aug 2026 01:22:10 +0000
Message-ID: <524665.c5459460845@nixpkgs.nixlore.dev>
In-Reply-To: <524665@nixpkgs.nixlore.dev>
References: <524665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524665#issuecomment-5459460845
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging status, since this went quiet.

Since 4.3.20 we disable updates by rewriting two spots in the bundle at build time: `auto_update_disabled:true` where the config object is built, which stops the 60-second startup check from arming, and an early return in `checkForUpdates`, since the manual path ignores the flag.

Both are `--replace-fail` on exact minified strings. The old sed patch silently no-opped on drift, which is how a bump quietly re-enables updates. The anchors have held 4.3.20 through 4.3.73, but that's luck.

Actual fix is upstream shipping a switch that kills both paths. VS Code's `update.mode` is the model.
