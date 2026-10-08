From: "capsudo" <capsudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Beeper - fix launcher badge
Date: Thu, 08 Oct 2026 21:46:11 +0000
Message-ID: <529945.c6069662831@nixpkgs.nixlore.dev>
In-Reply-To: <529945@nixpkgs.nixlore.dev>
References: <529945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529945#issuecomment-6069662831
X-GitHub-Login: capsudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed `libunity` has been dropped so this PR is now useless. FTR Electron 44 still supports app.setBadgeCount but does not require `libunity` dependency anymore:

> Notes: Restored `app.setBadgeCount` and `win.setProgressBar` for Linux. These APIs now support any dock or taskbar which implements the LauncherEntry D-Bus API, and they no longer require `libunity`.

source: https://github.com/electron/electron/pull/52895


The desktop ID mismatch is still unfixed though (Beeper internally sends its badge update to `Beeper.desktop` but the nix packaged beeper uses `beepertexts.desktop`), but I'll make a comment on PR #561494
