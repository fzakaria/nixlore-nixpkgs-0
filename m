From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Sun, 31 May 2026 14:31:41 +0000
Message-ID: <487711.c4587012604@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4587012604
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a non-exhaustive search I found some instances of argv being handled wrong:

`marktext` and `blockbench` had to be patched due to argv being offset by one. These don't even handle `isPackaged`, they just assume it's true.

There's `rocketchat-desktop` that checks `isPackaged` and drops the first two entries from argv if its not packaged and drops only the first entry if it's packaged.
This currently used wrapper sets `ELECTRON_IS_DEV=0`, but not `ELECTRON_FORCE_IS_PACKAGED=1` so it correctly drops two args, because it doesn't think it's packaged.
This package would break if we started forcing isPackaged to be true.

---

Also, I don't see `--inherit-argv0` being effective anywhere, even top isn't fooled by it and neither is `process.argv`

Can you show an instance where `--inherit-argv0` actually changes something? (for electron apps)
